#!/usr/bin/env python3
# Step 4-6: D棟 D2-LOCK-* 統一制御（独房A〜E / 集団房G1 / 証拠庫EV1）と非常事態ロックダウン
# 出力:
#   d2_locks_build.mcfunction       (D2ロックマーカー entity の再配置)
#   d2_lock_<id>_close/open.mcfunction
#   d2_locks_close.mcfunction / d2_locks_open.mcfunction
#   security_tick.mcfunction        (不法侵入警報 → 収監 → 監視室解除)
#   security_reset.mcfunction       (警報解除・収監解除・D2全ロック開錠)
#   lockdown_start / lockdown_tick / lockdown_end.mcfunction
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X
import os

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '..', '..', 'datapack', 'corp_campus', 'data', 'corp_campus', 'function')

# (id, x, y_lower, z, facing, label)
D2_LOCKS = [
    ('A', 15, 49, 49, 'west', 'D2-LOCK-A 独房A (MVP)'),
    ('B', -11, 49, 45, 'north', 'D2-LOCK-B 独房B'),
    ('C', -5, 49, 45, 'north', 'D2-LOCK-C 独房C'),
    ('D', 1, 49, 45, 'north', 'D2-LOCK-D 独房D'),
    ('E', -4, 49, 61, 'north', 'D2-LOCK-E 独房E'),
    ('G1', -19, 49, 45, 'north', 'D2-LOCK-G1 集団房G1'),
    ('EV1', -13, 49, 61, 'north', 'D2-LOCK-EV1 証拠保管庫EV-01'),
]

# ロックダウンで閉鎖する鉄扉 (x, y_lower, z, facing, label)
LOCKDOWN_DOORS = [
    (52, 65, 5, 'west', 'B1F 厨房裏口1'),
    (53, 65, 8, 'south', 'B1F 厨房裏口2'),
    (45, 72, 14, 'south', 'B2F テスト客室'),
    (24, 49, 45, 'west', 'D2-IN-01 裏廊下接続扉 (45)'),
    (24, 49, 46, 'west', 'D2-IN-01 裏廊下接続扉 (46)'),
    (24, 49, 47, 'west', 'D2-IN-01 裏廊下接続扉 (47)'),
]

# ロックダウンで閉鎖する自動ドア (x1,y1,z1,x2,y2,z2)
AUTO_DOORS = [
    (40, 65, 11, 40, 67, 13),
    (45, 65, 8, 47, 67, 8),
]
# ロックダウンで閉鎖するICゲート (壁ブロックで塞ぐ)
GATES = [
    (44, 65, 10, 44, 66, 14),
    (49, 65, 11, 49, 66, 13),
]


def save(name, lines):
    with open(os.path.join(OUT, name), 'w', encoding='utf-8', newline='\n') as f:
        f.write('\n'.join(lines) + '\n')
    print(name, len([l for l in lines if l and not l.startswith('#')]), 'commands')


def door_block(facing, half, open_):
    return f'minecraft:iron_door[facing={facing},half={half},hinge=left,open={str(open_).lower()}]'


def gen_d2():
    # マーカー: entity タグで全 D2 ロックを一括検知する (ロックIDは cc_d2_<id>)
    lines = ['# Step 4-6: D2-LOCK-* マーカー再配置 (kill → summon)',
             '# 対象: 独房A〜E / 集団房G1 / 証拠庫EV1 (合計 %d)' % len(D2_LOCKS),
             'kill @e[type=minecraft:marker,tag=cc_d2_lock]']
    for lid, x, y, z, f, label in D2_LOCKS:
        lines.append(f'summon minecraft:marker {x} {y} {z} {{Tags:["cc_d2_lock","cc_d2_{lid}"]}}')
    save('d2_locks_build.mcfunction', lines)

    # 個別 開閉
    all_close = ['# Step 4-6: D2-LOCK-* 全ロック閉鎖', 'function corp_campus:d2_locks_build']
    all_open = ['# Step 4-6: D2-LOCK-* 全ロック開錠', 'function corp_campus:d2_locks_build']
    for lid, x, y, z, f, label in D2_LOCKS:
        close_lines = [f'# Step 4-6: {label} を閉鎖 (施錠)',
                       f'setblock {x} {y} {z} {door_block(f, "lower", False)}',
                       f'setblock {x} {y + 1} {z} {door_block(f, "upper", False)}']
        open_lines = [f'# Step 4-6: {label} を開錠',
                      f'setblock {x} {y} {z} {door_block(f, "lower", True)}',
                      f'setblock {x} {y + 1} {z} {door_block(f, "upper", True)}']
        fid = lid.lower()  # command function IDs must be lowercase [a-z0-9_.-]
        save(f'd2_lock_{fid}_close.mcfunction', close_lines)
        save(f'd2_lock_{fid}_open.mcfunction', open_lines)
        all_close.append(f'function corp_campus:d2_lock_{fid}_close')
        all_open.append(f'function corp_campus:d2_lock_{fid}_open')
    save('d2_locks_close.mcfunction', all_close)
    save('d2_locks_open.mcfunction', all_open)


def gen_security():
    save('security_tick.mcfunction', [
        '# Step 2-4 / Step 4-6: 不法侵入警報 → 独房収監 → 監視室での解除ループ',
        '# 呼び出し: tick.mcfunction から毎tick実行する',
        '# D2-LOCK-* は tools/phase4/gen_security.py の登録リストとマーカー (cc_d2_lock / cc_d2_<id>) で統一管理する',
        '',
        '# --- 1. 立入禁止扉 (56,65,19) への不法侵入検知 (cc_role < 4) ---',
        '# まだタイマーが動いておらず、未収監のプレイヤーが進入した場合に発報',
        'execute as @a[x=55,y=65,z=18,dx=2,dy=2,dz=2,scores={cc_role=..3,cc_jailed=0,cc_jail_timer=0}] run scoreboard players set #global cc_alert 2',
        'execute as @a[x=55,y=65,z=18,dx=2,dy=2,dz=2,scores={cc_role=..3,cc_jailed=0,cc_jail_timer=0}] run scoreboard players add #global cc_log_seq 1',
        'execute as @a[x=55,y=65,z=18,dx=2,dy=2,dz=2,scores={cc_role=..3,cc_jailed=0,cc_jail_timer=0}] at @s run playsound corp_campus:sfx.log_alert master @a ~ ~ ~ 1 0.7',
        'execute as @a[x=55,y=65,z=18,dx=2,dy=2,dz=2,scores={cc_role=..3,cc_jailed=0,cc_jail_timer=0}] run tellraw @a [{"text":"[警報] ","color":"red","bold":true},{"selector":"@s","color":"yellow"},{"text":" が立入禁止区画 (56,65,19) に不法侵入しました！3秒後にD棟B2F独房Aへ転送します。","color":"red"}]',
        'execute as @a[x=55,y=65,z=18,dx=2,dy=2,dz=2,scores={cc_role=..3,cc_jailed=0,cc_jail_timer=0}] run scoreboard players set @s cc_jail_timer 60',
        '',
        '# --- 2. 収監タイマーの減算 ---',
        'scoreboard players remove @a[scores={cc_jail_timer=2..}] cc_jail_timer 1',
        '',
        '# --- 3. タイマーが1になったら D棟B2F独房A (12,49,50) へ転送＆収監 ---',
        '# D2-LOCK-A は統一制御関数で閉鎖する',
        'execute as @a[scores={cc_jail_timer=1}] run function corp_campus:d2_lock_a_close',
        'execute as @a[scores={cc_jail_timer=1}] run playsound corp_campus:sfx.door_heavy master @s ~ ~ ~ 1 0.8',
        'execute as @a[scores={cc_jail_timer=1}] run tp @s 12.5 49.0 50.5',
        'execute as @a[scores={cc_jail_timer=1}] run scoreboard players set @s cc_jailed 1',
        'execute as @a[scores={cc_jail_timer=1}] run tellraw @s [{"text":"[保安] ","color":"dark_red","bold":true},{"text":"D棟B2F独房Aに収監されました。監視室端末 (16,57,48) で解除できます。","color":"red"}]',
        'execute as @a[scores={cc_jail_timer=1}] run scoreboard players set @s cc_jail_timer 0',
        '',
        '# --- 4. 監視室端末 (16,57,48) 付近で解除を実行 ---',
        '# 端末に近づいた瞬間（一度離れるまで再発動しない）',
        'execute as @a[x=15,y=57,z=47,dx=2,dy=2,dz=2,tag=!cc_reset_ready] if score #global cc_alert matches 2 run function corp_campus:security_reset',
        'execute as @a[x=15,y=57,z=47,dx=2,dy=2,dz=2,tag=!cc_reset_ready] if entity @a[scores={cc_jailed=1}] run function corp_campus:security_reset',
        'execute as @a[x=15,y=57,z=47,dx=2,dy=2,dz=2] run tag @s add cc_reset_ready',
        'execute as @a[tag=cc_reset_ready] unless entity @s[x=15,y=57,z=47,dx=2,dy=2,dz=2] run tag @s remove cc_reset_ready',
    ])

    save('security_reset.mcfunction', [
        '# Step 2-4 / Step 4-6: 警報・収監リセット＆D2-LOCK-* 全ロック開錠',
        '# 監視室端末 (16,57,48) または /function corp_campus:security_reset から実行',
        '# ロックダウン中 (cc_lockdown=1) は警報と扉を解除せず、収監フラグのみ解除する',
        'scoreboard players add #global cc_log_seq 1',
        '',
        '# 収監フラグ解除・タイマー初期化',
        'scoreboard players set @a[scores={cc_jailed=1}] cc_jailed 0',
        'scoreboard players set @a[scores={cc_jail_timer=1..}] cc_jail_timer 0',
        '',
        '# 通常時のみ警報解除と D2-LOCK-* 全開錠',
        'execute unless score #global cc_lockdown matches 1 run scoreboard players set #global cc_alert 0',
        'execute unless score #global cc_lockdown matches 1 run function corp_campus:d2_locks_open',
        'execute unless score #global cc_lockdown matches 1 as @a at @s run playsound corp_campus:sfx.ui_click master @s ~ ~ ~ 1 1.0',
        'execute unless score #global cc_lockdown matches 1 run tellraw @a [{"text":"[保安] ","color":"green","bold":true},{"text":"警報を解除し、D2-LOCK-A〜E / G1 / EV-01 の扉を開錠しました。","color":"green"}]',
        'execute if score #global cc_lockdown matches 1 run tellraw @a [{"text":"[保安] ","color":"yellow","bold":true},{"text":"収監を解除しました。ロックダウン継続中です（解除は /function corp_campus:time_set_0 など）。","color":"yellow"}]',
    ])


def gen_lockdown():
    start = [
        '# Step 4-6: 非常事態ロックダウン開始 (time_set_9 / time_phase_9 から呼ぶ)',
        'scoreboard players set #global cc_alert 2',
        'scoreboard players set #global cc_lockdown 1',
        'scoreboard players set #siren cc_lockdown 0',
        'scoreboard players add #global cc_log_seq 1',
        'time set 18000',
        '',
        '# 自動ドアを防火シャッター (iron_bars) で封鎖',
    ]
    for x1, y1, z1, x2, y2, z2 in AUTO_DOORS:
        start.append(f'fill {x1} {y1} {z1} {x2} {y2} {z2} minecraft:iron_bars')
    start.append('')
    start.append('# ICゲートを壁ブロックで封鎖')
    for x1, y1, z1, x2, y2, z2 in GATES:
        start.append(f'fill {x1} {y1} {z1} {x2} {y2} {z2} minecraft:polished_blackstone_wall')
    start.append('')
    start.append('# 鉄扉を閉鎖 (厨房・テスト客室・D棟連絡扉)')
    for x, y, z, f, label in LOCKDOWN_DOORS:
        start.append(f'setblock {x} {y} {z} {door_block(f, "lower", False)}')
        start.append(f'setblock {x} {y + 1} {z} {door_block(f, "upper", False)}')
    start += [
        '',
        '# D2独房・集団房・証拠庫と全ホテル客室扉を閉鎖',
        'function corp_campus:d2_locks_close',
        'function corp_campus:hotel_lockdown',
        '',
        '# 全 cc_light マーカーを赤色警戒灯 (redstone_lamp lit) に切り替え',
        'execute as @e[type=minecraft:marker,tag=cc_light] at @s run setblock ~ ~ ~ minecraft:redstone_lamp[lit=true]',
        '',
        'execute as @a at @s run playsound corp_campus:voice.alert_on master @s ~ ~ ~ 1 0.8',
        'title @a title [{"text":"非常事態（ロックダウン）","color":"red","bold":true}]',
        'title @a subtitle [{"text":"全棟の扉・シャッターを閉鎖しました — 解除は /function corp_campus:time_set_0 など","color":"red"}]',
    ]
    save('lockdown_start.mcfunction', start)

    save('lockdown_tick.mcfunction', [
        '# Step 4-6 / Phase A: 警報・ロックダウン中の非常サイレン',
        '# cc_alert=2（不法侵入警報・ロックダウン）の間、全プレイヤーの位置で約7秒周期にループ再生し続ける',
        '# 呼び出し: phase4_tick.mcfunction',
        'execute unless score #global cc_alert matches 2 run scoreboard players set #siren cc_lockdown 0',
        'execute if score #global cc_alert matches 2 unless score #siren cc_lockdown matches 1.. run scoreboard players set #siren cc_lockdown 140',
        'execute if score #global cc_alert matches 2 run scoreboard players add #siren cc_lockdown 1',
        'execute if score #global cc_alert matches 2 if score #siren cc_lockdown matches 141.. as @a at @s run playsound corp_campus:sfx.siren_loop master @s ~ ~ ~ 1 1.0',
        'execute if score #global cc_alert matches 2 if score #siren cc_lockdown matches 141.. run scoreboard players set #siren cc_lockdown 1',
    ])

    end = [
        '# Step 4-6: 非常事態ロックダウン解除 (time_apply でフェーズが9以外へ戻った時)',
        'scoreboard players set #global cc_lockdown 0',
        'scoreboard players set #siren cc_lockdown 0',
        'scoreboard players set #global cc_alert 0',
        '',
        '# 防火シャッターを自動ドアへ戻す',
    ]
    for x1, y1, z1, x2, y2, z2 in AUTO_DOORS:
        end.append(f'execute if block {x1} {y1} {z1} minecraft:iron_bars run fill {x1} {y1} {z1} {x2} {y2} {z2} minecraft:light_blue_stained_glass')
    end += [
        '',
        '# 照明マーカーを通常の sea_lantern に戻す（直後に各時間帯の照明関数が適用される）',
        'execute as @e[type=minecraft:marker,tag=cc_light] at @s run setblock ~ ~ ~ minecraft:sea_lantern',
        '',
        'execute as @a at @s run playsound corp_campus:voice.alert_off master @s ~ ~ ~ 1 1.0',
        'title @a title [{"text":"ロックダウン解除","color":"green","bold":true}]',
        'title @a subtitle [{"text":"通常の時間帯運用に戻ります","color":"green"}]',
    ]
    save('lockdown_end.mcfunction', end)


if __name__ == '__main__':
    gen_d2()
    gen_security()
    gen_lockdown()
