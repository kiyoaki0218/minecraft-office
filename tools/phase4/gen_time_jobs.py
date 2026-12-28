#!/usr/bin/env python3
# Step 4-4: 時間帯サイクル (cc_time_phase) と業務クエスト (cc_job_status) の mcfunction を生成する。
# 出力:
#   time_tick / time_advance / time_apply / time_phase_0..3,9 / time_set_0..3,9
#   time_lights_dim / time_lights_full
#   build_job_plates / job_tick / job_* (9プレート用ハンドラ) / jobs
import glob
import json
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '..', '..', 'datapack', 'corp_campus', 'data', 'corp_campus', 'function')


def save(name, lines):
    with open(os.path.join(OUT, name), 'w', encoding='utf-8', newline='\n') as f:
        f.write('\n'.join(lines) + '\n')
    print(name, len([l for l in lines if l and not l.startswith('#')]), 'commands')


def collect_lamps():
    # Step 4-6: cc_light マーカー方式。既存の全 build_*.mcfunction の sea_lantern を走査して
    # 座標ごとに role (hallway / hallway_deep / office) を割り当てる。
    # 将来の A/C 棟・MVP も sea_lantern を置いて build_light_markers を再実行すれば自動で編入される。
    hotel = set()
    dset = set()
    for fn, target in (('lamps_hotel.json', hotel), ('lamps_d.json', dset)):
        p = os.path.join(HERE, fn)
        if os.path.exists(p):
            for x, y, z in json.load(open(p, encoding='utf-8')):
                target.add((x, y, z))
    lamps = {}
    for p in sorted(glob.glob(os.path.join(OUT, 'build_*.mcfunction'))):
        fn = os.path.basename(p)
        for line in open(p, encoding='utf-8'):
            m = re.match(r'setblock (-?\d+) (-?\d+) (-?\d+) minecraft:sea_lantern\s*$', line.strip())
            if not m:
                continue
            x, y, z = int(m[1]), int(m[2]), int(m[3])
            if (x, y, z) in hotel:
                role = 'hallway'
            elif (x, y, z) in dset:
                role = 'hallway_deep' if y in (54, 62) else 'hallway'
            elif fn in ('build_b3f.mcfunction', 'build_b4f.mcfunction') and \
                    ((41 <= x <= 44) or (79 <= x <= 82) or (-24 <= z <= -21) or (21 <= z <= 24)):
                role = 'hallway'
            else:
                role = 'office'
            lamps[(x, y, z)] = role
    return lamps


def gen_time():
    lamps = collect_lamps()
    counts = {}
    for role in lamps.values():
        counts[role] = counts.get(role, 0) + 1
    markers = ['# Step 4-6: cc_light マーカー再配置 (kill → summon)',
               '# 対象: build_*.mcfunction の sea_lantern 全 %d 灯 (hallway %d / hallway_deep %d / office %d)' % (
                   len(lamps), counts.get('hallway', 0), counts.get('hallway_deep', 0), counts.get('office', 0)),
               'kill @e[type=minecraft:marker,tag=cc_light]']
    for (x, y, z), role in sorted(lamps.items()):
        markers.append(f'summon minecraft:marker {x} {y} {z} {{Tags:["cc_light","cc_light_{role}"]}}')
    save('build_light_markers.mcfunction', markers)

    dim = ['# Step 4-6: 昼の廊下減光 (cc_light マーカー方式・座標ハードコードなし)',
           '# hallway: smooth_quartz / hallway_deep (D棟地下 y54/62): polished_deepslate',
           '# office と emergency ロールは点灯維持',
           '# 対象: hallway %d 灯 (うち hallway_deep %d 灯)' % (
               counts.get('hallway', 0) + counts.get('hallway_deep', 0), counts.get('hallway_deep', 0)),
           'execute as @e[type=minecraft:marker,tag=cc_light_hallway] at @s run setblock ~ ~ ~ minecraft:smooth_quartz',
           'execute as @e[type=minecraft:marker,tag=cc_light_hallway_deep] at @s run setblock ~ ~ ~ minecraft:polished_deepslate']
    mins = ['# Step 4-6: 深夜に最小保安灯のみ (hallway / office を消灯、emergency は点灯維持)',
            '# 対象: hallway %d 灯 / office %d 灯' % (
                counts.get('hallway', 0) + counts.get('hallway_deep', 0), counts.get('office', 0)),
            'execute as @e[type=minecraft:marker,tag=cc_light_hallway] at @s run setblock ~ ~ ~ minecraft:smooth_quartz',
            'execute as @e[type=minecraft:marker,tag=cc_light_hallway_deep] at @s run setblock ~ ~ ~ minecraft:polished_deepslate',
            'execute as @e[type=minecraft:marker,tag=cc_light_office] at @s run setblock ~ ~ ~ minecraft:smooth_quartz']
    full = ['# Step 4-6: 朝・夜・非常時に全照明を点灯 (sea_lantern に戻す)',
            '# 対象: cc_light マーカー全 %d 灯 (hallway / hallway_deep / office / emergency)' % len(lamps),
            'execute as @e[type=minecraft:marker,tag=cc_light] at @s run setblock ~ ~ ~ minecraft:sea_lantern']
    save('time_lights_dim.mcfunction', dim)
    save('time_lights_min.mcfunction', mins)
    save('time_lights_full.mcfunction', full)

    save('time_tick.mcfunction', [
        '# Step 4-4: 時間帯サイクル タイマー (1フェーズ = 6000tick = 5分、1周20分)',
        '# タイマー値は #timer の cc_time_phase スコア、現在フェーズは #global cc_time_phase (0:朝/1:昼/2:夜/3:深夜/9:非常)',
        '# 呼び出し: phase4_tick.mcfunction',
        'execute if score #global cc_time_phase matches 0..3 run scoreboard players add #timer cc_time_phase 1',
        'execute if score #timer cc_time_phase matches 6000.. run function corp_campus:time_advance',
    ])
    save('time_advance.mcfunction', [
        '# Step 4-4: 次の時間帯へ進める (0→1→2→3→0)。非常事態(9)は自動で進まない。',
        '# 次の値を #next に入れてから #global へ反映する（連続代入で1回の呼び出しに複数進まないように）。',
        'scoreboard players set #next cc_time_phase 0',
        'execute if score #global cc_time_phase matches 0 run scoreboard players set #next cc_time_phase 1',
        'execute if score #global cc_time_phase matches 1 run scoreboard players set #next cc_time_phase 2',
        'execute if score #global cc_time_phase matches 2 run scoreboard players set #next cc_time_phase 3',
        'execute if score #global cc_time_phase matches 3 run scoreboard players set #next cc_time_phase 0',
        'scoreboard players operation #global cc_time_phase = #next cc_time_phase',
        'scoreboard players set #timer cc_time_phase 0',
        'function corp_campus:time_apply',
    ])
    save('time_apply.mcfunction', [
        '# Step 4-4 / Step 4-6: cc_time_phase に応じて時刻・照明・演出を切り替える',
        '# 非常事態(9)から通常フェーズへ戻った時はロックダウンを解除してから照明を適用する',
        'execute if score #global cc_time_phase matches 9 run function corp_campus:time_phase_9',
        'execute unless score #global cc_time_phase matches 9 if score #global cc_lockdown matches 1 run function corp_campus:lockdown_end',
        'execute if score #global cc_time_phase matches 0 run function corp_campus:time_phase_0',
        'execute if score #global cc_time_phase matches 1 run function corp_campus:time_phase_1',
        'execute if score #global cc_time_phase matches 2 run function corp_campus:time_phase_2',
        'execute if score #global cc_time_phase matches 3 run function corp_campus:time_phase_3',
    ])
    save('time_phase_0.mcfunction', [
        '# Step 4-4: 朝 (0) — 出勤・開店準備',
        'time set 1000',
        'function corp_campus:time_lights_full',
        'playsound minecraft:block.note_block.pling master @a ~ ~ ~ 1 1.2',
        'title @a title [{"text":"朝 (6:00)","color":"gold","bold":true}]',
        'title @a subtitle [{"text":"出勤・開店準備の時間帯 — 街の照明が点灯します","color":"yellow"}]',
    ])
    save('time_phase_1.mcfunction', [
        '# Step 4-4: 昼 (1) — 商業ピーク・公共廊下は消灯で省エネ',
        'time set 6000',
        'function corp_campus:time_lights_dim',
        'playsound minecraft:block.note_block.pling master @a ~ ~ ~ 1 1.5',
        'title @a title [{"text":"昼 (12:00)","color":"gold","bold":true}]',
        'title @a subtitle [{"text":"商業フロアがにぎわう時間帯 — 公共廊下の照明を消灯","color":"yellow"}]',
    ])
    save('time_phase_2.mcfunction', [
        '# Step 4-4: 夜 (2) — ホテル・スパ・展望バー・コンビニ',
        'time set 13000',
        'function corp_campus:time_lights_full',
        'playsound minecraft:block.note_block.chime master @a ~ ~ ~ 1 1.0',
        'title @a title [{"text":"夜 (18:00)","color":"gold","bold":true}]',
        'title @a subtitle [{"text":"ホテル・スパ・展望バーの時間帯 — 全照明を点灯","color":"yellow"}]',
    ])
    save('time_phase_3.mcfunction', [
        '# Step 4-4: 深夜 (3) — 巡回警備・搬入・裏通路',
        'time set 18000',
        'function corp_campus:time_lights_min',
        'playsound minecraft:block.note_block.bass master @a ~ ~ ~ 1 0.8',
        'title @a title [{"text":"深夜 (0:00)","color":"gold","bold":true}]',
        'title @a subtitle [{"text":"巡回警備・搬入の時間帯 — 最小保安灯のみ","color":"yellow"}]',
    ])
    save('time_phase_9.mcfunction', [
        '# Step 4-4 / Step 4-6: 非常事態 (9) — ロックダウン開始 (自動では進まない)',
        'function corp_campus:lockdown_start',
    ])
    for n in (0, 1, 2, 3, 9):
        save(f'time_set_{n}.mcfunction', [
            f'# Step 4-4: 時間帯を手動で {n} に設定して反映する',
            f'scoreboard players set #global cc_time_phase {n}',
            'scoreboard players set #timer cc_time_phase 0',
            'function corp_campus:time_apply',
        ])


# ---------------------------------------------------------------- 業務クエスト
PLATES = [
    # (key, x, y, z, job, role, label)
    ('j1a', 73, 65, -27, 'j1a', '調理・配膳 受付 (B棟1F カフェ)'),
    ('j1b', 44, 65, -22, 'j1b', '調理・配膳 調理 (B棟1F 厨房②)'),
    ('j1c', 70, 65, -10, 'j1c', '調理・配膳 配膳 (B棟1F カフェ)'),
    ('j2a', 85, 65, -12, 'j2a', '物流運搬 受付 (B棟1F 倉庫)'),
    ('j2b', 85, 72, -12, 'j2b', '物流運搬 納品 (B棟2F 倉庫)'),
    ('j3a', -12, 65, 61, 'j3a', '警備巡回 受付 (D棟1F 警備詰所)'),
    ('j3b', 44, 65, 18, 'j3b', '警備巡回 チェックポイント1 (B棟1F EVロビー)'),
    ('j3c', 45, 72, -3, 'j3c', '警備巡回 チェックポイント2 (B棟2F 北側廊下)'),
    ('j3d', 20, 57, 50, 'j3d', '警備巡回 チェックポイント3 (D棟B1F 監視室)'),
]
PLATE_BLOCK = 'minecraft:heavy_weighted_pressure_plate'


def title(text, color='green'):
    return '[{"text":"[業務] ","color":"aqua","bold":true},{"text":"' + text + '","color":"' + color + '"}]'


def gen_jobs():
    # プレート設置
    lines = ['# Step 4-4: 業務クエスト用プレート設置 (heavy_weighted_pressure_plate)',
             '# 実行方法: /function corp_campus:build_job_plates']
    for key, x, y, z, fn, label in PLATES:
        lines.append(f'setblock {x} {y} {z} {PLATE_BLOCK}')
    lines.append('tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-4 業務クエスト用プレート9個を設置しました（/function corp_campus:jobs で案内）。","color":"green"}]')
    save('build_job_plates.mcfunction', lines)

    # job_tick
    lines = ['# Step 4-4: 業務クエスト用プレートの踏み直し防止とトリガー',
             '# 呼び出し: phase4_tick.mcfunction']
    for key, x, y, z, fn, label in PLATES:
        lines.append(f'execute as @a[tag=!cc_p_{key}] at @s unless block ~ ~ ~ {PLATE_BLOCK} run tag @s add cc_p_{key}')
    for key, x, y, z, fn, label in PLATES:
        # プレートのマスにいるプレイヤーだけを対象にする (固定座標の if block だけだと全世界のタグ持ちが反応する)
        lines.append(f'execute as @a[x={x},y={y},z={z},dx=0,dy=0,dz=0,tag=cc_p_{key}] if block {x} {y} {z} {PLATE_BLOCK} run function corp_campus:job_{fn}')
    save('job_tick.mcfunction', lines)

    accept_help = [
        'tag @s remove cc_j_tmp',
        'tag @s remove cc_j_new',
        'execute if items entity @s weapon.mainhand minecraft:paper[minecraft:custom_data~{cc_card:true}] if entity @s[scores={cc_role=1..}] run tag @s add cc_j_tmp',
        'execute unless entity @s[tag=cc_j_tmp] run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.5',
        'execute unless entity @s[tag=cc_j_tmp] run title @s actionbar ' + title('ICカード（Employee以上）をメインハンドに持ってください', 'red'),
        'execute if entity @s[tag=cc_j_tmp,scores={cc_job_status=1..}] run title @s actionbar ' + title('すでに業務を受注中です（完了してから受注してください）', 'yellow'),
    ]

    def accept_fn(key, job_no, text):
        lines = [f'# Step 4-4: 業務クエスト{job_no} 受注プレート',
                 f'tag @s remove cc_p_{key}']
        lines += accept_help
        lines += [
            'execute if entity @s[tag=cc_j_tmp,scores={cc_job_status=0}] run tag @s add cc_j_new',
            f'execute if entity @s[tag=cc_j_new] run scoreboard players set @s cc_job_status {job_no}',
            'execute if entity @s[tag=cc_j_new] run tag @s remove cc_j_step1',
            'execute if entity @s[tag=cc_j_new] run tag @s remove cc_j_step2',
            'execute if entity @s[tag=cc_j_new] run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.6',
            'execute if entity @s[tag=cc_j_new] run scoreboard players add #global cc_log_seq 1',
            'execute if entity @s[tag=cc_j_new] run title @s actionbar ' + title(text),
            'tag @s remove cc_j_new',
            'tag @s remove cc_j_tmp',
        ]
        save(f'job_{key}.mcfunction', lines)

    def step_fn(key, job_no, step_no, text):
        lines = [f'# Step 4-4: 業務クエスト{job_no} チェックポイント{step_no}',
                 f'tag @s remove cc_p_{key}',
                 'tag @s remove cc_j_new',
                 f'execute if entity @s[scores={{cc_job_status={job_no}}}] unless entity @s[tag=cc_j_step{step_no}] run tag @s add cc_j_new',
                 f'execute if entity @s[tag=cc_j_new] run tag @s add cc_j_step{step_no}',
                 'execute if entity @s[tag=cc_j_new] run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.4',
                 'execute if entity @s[tag=cc_j_new] run title @s actionbar ' + title(text),
                 f'execute if entity @s[tag=cc_j_new,scores={{cc_job_status={job_no}}}] run scoreboard players add @s cc_job_status 0',
                 f'execute unless entity @s[tag=cc_j_new] if entity @s[tag=cc_j_step{step_no}] run title @s actionbar ' + title('このチェックポイントは確認済みです', 'yellow'),
                f'execute unless entity @s[scores={{cc_job_status={job_no}}}] unless entity @s[tag=cc_j_step{step_no}] run title @s actionbar ' + title('この業務は受注していません', 'yellow'),
                 'tag @s remove cc_j_new']
        # 不要な行 (スコアを0にする行) を除去
        lines = [l for l in lines if 'scoreboard players add @s cc_job_status 0' not in l]
        save(f'job_{key}.mcfunction', lines)

    def complete_fn(key, job_no, reward, req, ok_text, hint_text):
        lines = [f'# Step 4-4: 業務クエスト{job_no} 完了 (報酬 {reward} CR)',
                 f'tag @s remove cc_p_{key}',
                 'tag @s remove cc_j_new',
                 f'execute if entity @s[scores={{cc_job_status={job_no}}}' + req + '] run tag @s add cc_j_new',
                 'execute if entity @s[tag=cc_j_new] run scoreboard players add @s cc_credit ' + str(reward),
                 'execute if entity @s[tag=cc_j_new] run scoreboard players set @s cc_job_status 0',
                 'execute if entity @s[tag=cc_j_new] run tag @s remove cc_j_step1',
                 'execute if entity @s[tag=cc_j_new] run tag @s remove cc_j_step2',
                 'execute if entity @s[tag=cc_j_new] run scoreboard players add #global cc_log_seq 1',
                 'execute if entity @s[tag=cc_j_new] run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 1 1.4',
                 'execute if entity @s[tag=cc_j_new] run title @s actionbar [{"text":"[業務] ","color":"aqua","bold":true},{"text":"' + ok_text + ' (+' + str(reward) + ' CR / 残高 ","color":"green"},{"score":{"name":"@s","objective":"cc_credit"},"color":"yellow"},{"text":" CR)","color":"green"}]',
                 f'execute if entity @s[scores={{cc_job_status={job_no}}}] unless entity @s[' + 'tag=cc_j_new] run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.6',
                 f'execute if entity @s[scores={{cc_job_status={job_no}}}] unless entity @s[' + 'tag=cc_j_new] run title @s actionbar ' + title(hint_text, 'yellow'),
                 f'execute unless entity @s[scores={{cc_job_status={job_no}}}] unless entity @s[' + 'tag=cc_j_new] run title @s actionbar ' + title('この業務は受注していません', 'yellow'),
                 'tag @s remove cc_j_new']
        save(f'job_{key}.mcfunction', lines)

    # 受注
    accept_fn('j1a', 1, '調理・配膳 を受注: 厨房② (B棟1F 北) で調理 → カフェで配膳 → 300 CR')
    accept_fn('j2a', 2, '物流運搬 を受注: B棟1F 倉庫 → B棟2F 倉庫へ納品 → 350 CR')
    accept_fn('j3a', 3, '警備巡回 を受注: B棟1F EVロビー → B棟2F 北廊下 → D棟B1F 監視室 → 400 CR')
    # 途中チェックポイント
    step_fn('j1b', 1, 1, '調理完了: カフェ (B棟1F) のカウンター前で配膳してください')
    step_fn('j3b', 3, 1, '巡回チェックポイント1 確認: 次は B棟2F 北側廊下 (45,72,-3)')
    step_fn('j3c', 3, 2, '巡回チェックポイント2 確認: 最後に D棟B1F 監視室 (20,57,50)')
    # 完了
    complete_fn('j1c', 1, 300, ',tag=cc_j_step1', '調理・配膳 完了', '先に厨房② (44,65,-22) のプレートで調理してください')
    complete_fn('j2b', 2, 350, '', '物流運搬 完了', '物流運搬を受注していません')
    complete_fn('j3d', 3, 400, ',tag=cc_j_step2', '警備巡回 完了', 'チェックポイント1と2を先に回ってください')

    # 案内
    save('jobs.mcfunction', [
        '# Step 4-4: 業務クエストの案内をチャットに表示',
        'tellraw @s [{"text":"=== 業務クエスト (cc_job_status) ===","color":"aqua","bold":true}]',
        'tellraw @s [{"text":"受注には ICカード (Employee以上) をメインハンドに持ってプレートに乗る必要があります。","color":"white"}]',
        'tellraw @s [{"text":"[1] 調理・配膳 (300 CR): 受注 (73,65,-27 カフェ) → 調理 (44,65,-22 厨房②) → 配膳 (70,65,-10 カフェ)","color":"green"}]',
        'tellraw @s [{"text":"[2] 物流運搬 (350 CR): 受注 (85,65,-12 B棟1F倉庫) → 納品 (85,72,-12 B棟2F倉庫)","color":"green"}]',
        'tellraw @s [{"text":"[3] 警備巡回 (400 CR): 受注 (-12,65,61 D棟1F警備詰所) → (44,65,18 B棟1F EVロビー) → (45,72,-3 B棟2F北廊下) → (20,57,50 D棟B1F監視室)","color":"green"}]',
        'tellraw @s [{"text":"時間帯: 0:朝 / 1:昼 / 2:夜 / 3:深夜 / 9:非常事態。5分ごとに自動で進みます (/function corp_campus:time_set_0〜3,9 で手動切替)。","color":"yellow"}]',
    ])


if __name__ == '__main__':
    gen_time()
    gen_jobs()
