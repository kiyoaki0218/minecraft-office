#!/usr/bin/env python3
# Step 4-2 データパック: ホテルフロント予約 (cc_room_id) と客室扉の鍵判定を生成する。
# 入力: tools/phase4/hotel_rooms.json
# 出力:
#   datapack/.../function/hotel_tick.mcfunction       (フロントのプレート検知 + 扉判定呼び出し)
#   datapack/.../function/hotel_checkin.mcfunction    (チェックイン: 空室を1室割当)
#   datapack/.../function/hotel_checkout.mcfunction   (チェックアウト: 部屋を解放)
#   datapack/.../function/hotel_doors.mcfunction      (客室扉の開閉: cc_room_id 一致 + Hotel Guest以上)
#   datapack/.../function/hotel_deny.mcfunction       (部屋違いの警告)
#   datapack/.../function/hotel_init.mcfunction       (空室フラグ #room<id> の初期化)
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '..', '..', 'datapack', 'corp_campus', 'data', 'corp_campus', 'function')


def save(name, lines):
    with open(os.path.join(OUT, name), 'w', encoding='utf-8', newline='\n') as f:
        f.write('\n'.join(lines) + '\n')
    print(name, len([l for l in lines if l and not l.startswith('#')]), 'commands')


def main():
    rooms = json.load(open(os.path.join(HERE, 'hotel_rooms.json'), encoding='utf-8'))
    ids = [r['id'] for r in rooms]
    PLATE_LINE = 'minecraft:heavy_weighted_pressure_plate'
    CHECKIN = (64, 93, -5)   # 5F フロント チェックイン
    CHECKOUT = (62, 93, -5)  # 5F フロント チェックアウト
    ROOM_TICKS = 24000       # Step 4-6: 契約期限 (1周=24,000 tick)

    # ---- hotel_init: 空室フラグ初期化 (cc_room_id 客室ID の偽プレイヤー #room<id>) ----
    lines = ['# Step 4-2: 空室フラグ #room<id> を cc_room_id スコアボードに初期化（0 = 空室）',
             '# hotel_tick から1回だけ実行される']
    for rid in ids:
        lines.append(f'scoreboard players add #room{rid} cc_room_id 0')
    lines.append('scoreboard players set #hotel_init cc_room_id 1')
    save('hotel_init.mcfunction', lines)

    # ---- hotel_tick ----
    lines = ['# Step 4-2: ホテル フロント受付プレート検知（毎tick・ホテル階にプレイヤーがいる時のみ）',
             '# 呼び出し: phase4_tick.mcfunction',
             '',
             '# 0. 空室フラグを1回だけ初期化',
             'execute unless score #hotel_init cc_room_id matches 1 run function corp_campus:hotel_init',
             '',
             '# 1. フロントのプレート (チェックイン / チェックアウト) の踏み直し防止',
             'execute as @a[tag=!cc_fd_ready] at @s unless block ~ ~ ~ ' + PLATE_LINE + ' run tag @s add cc_fd_ready',
             f'execute as @a[x={CHECKIN[0]},y={CHECKIN[1]},z={CHECKIN[2]},dx=0,dy=0,dz=0,tag=cc_fd_ready] if block {CHECKIN[0]} {CHECKIN[1]} {CHECKIN[2]} {PLATE_LINE} run function corp_campus:hotel_checkin',
             f'execute as @a[x={CHECKOUT[0]},y={CHECKOUT[1]},z={CHECKOUT[2]},dx=0,dy=0,dz=0,tag=cc_fd_ready] if block {CHECKOUT[0]} {CHECKOUT[1]} {CHECKOUT[2]} {PLATE_LINE} run function corp_campus:hotel_checkout',
             '',
             '# 2. 客室扉の開閉判定',
             'function corp_campus:hotel_doors']
    save('hotel_tick.mcfunction', lines)

    # ---- hotel_checkin ----
    lines = ['# Step 4-2: ホテル チェックイン（5F フロント受付プレート）',
             '# Hotel Guest (cc_role >= 3) + メインハンドに ICカードが必要。空室のうち若い番号を1室割当。',
             'tag @s remove cc_fd_ready',
             'tag @s remove cc_fd_card',
             'tag @s remove cc_assign',
             'tag @s remove cc_newroom',
             'execute if items entity @s weapon.mainhand minecraft:paper[minecraft:custom_data~{cc_card:true}] run tag @s add cc_fd_card',
             'execute unless entity @s[tag=cc_fd_card] run title @s actionbar [{"text":"[HOTEL] ","color":"gold","bold":true},{"text":"ICカードをメインハンドに持ってください","color":"red"}]',
             'execute unless entity @s[tag=cc_fd_card] run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.5',
             'execute if entity @s[tag=cc_fd_card] unless entity @s[scores={cc_role=3..}] run title @s actionbar [{"text":"[HOTEL] ","color":"gold","bold":true},{"text":"Hotel Guest 以上のカードが必要です","color":"red"}]',
             'execute if entity @s[tag=cc_fd_card] unless entity @s[scores={cc_role=3..}] run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.5',
             'execute if entity @s[tag=cc_fd_card,scores={cc_role=3..,cc_room_id=1..}] run title @s actionbar [{"text":"[HOTEL] ","color":"gold","bold":true},{"text":"すでに客室 ","color":"yellow"},{"score":{"name":"@s","objective":"cc_room_id"},"color":"white"},{"text":" を契約中です（チェックアウトは受付左のプレート）","color":"yellow"}]',
             'execute if entity @s[tag=cc_fd_card,scores={cc_role=3..,cc_room_id=0}] run tag @s add cc_assign']
    for rid in ids:
        lines.append(f'execute as @s[tag=cc_assign] if score #room{rid} cc_room_id matches 0 run scoreboard players set @s cc_room_id {rid}')
        lines.append(f'execute as @s[tag=cc_assign] if score @s cc_room_id matches {rid} run scoreboard players set #room{rid} cc_room_id 1')
        lines.append(f'execute as @s[tag=cc_assign] if score @s cc_room_id matches {rid} run tag @s add cc_newroom')
        lines.append('execute as @s[tag=cc_assign] if score @s cc_room_id matches 1.. run tag @s remove cc_assign')
    lines += [
        'execute if entity @s[tag=cc_newroom] run scoreboard players set @s cc_room_expire 24000',
        'execute if entity @s[tag=cc_newroom] run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 1 1.4',
        'execute if entity @s[tag=cc_newroom] run scoreboard players add #global cc_log_seq 1',
        'execute if entity @s[tag=cc_newroom] run title @s actionbar [{"text":"[HOTEL] ","color":"gold","bold":true},{"text":"チェックイン完了: 客室 ","color":"green"},{"score":{"name":"@s","objective":"cc_room_id"},"color":"white"},{"text":"（カードで扉が開きます）","color":"green"}]',
        'execute if entity @s[tag=cc_fd_card,scores={cc_role=3..,cc_room_id=0}] unless entity @s[tag=cc_newroom] run title @s actionbar [{"text":"[HOTEL] ","color":"gold","bold":true},{"text":"空室がありません（満室）","color":"red"}]',
        'execute if entity @s[tag=cc_fd_card,scores={cc_role=3..,cc_room_id=0}] unless entity @s[tag=cc_newroom] run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.5',
        'tag @s remove cc_newroom',
        'tag @s remove cc_assign',
        'tag @s remove cc_fd_card']
    save('hotel_checkin.mcfunction', lines)

    # ---- hotel_checkout ----
    lines = ['# Step 4-2: ホテル チェックアウト（5F フロント受付・左のプレート）',
             'tag @s remove cc_fd_ready',
             'tag @s remove cc_co_ok',
             'execute if entity @s[scores={cc_room_id=1..}] run tag @s add cc_co_ok']
    for rid in ids:
        lines.append(f'execute if entity @s[scores={{cc_room_id={rid}}}] run scoreboard players set #room{rid} cc_room_id 0')
    lines += [
        'execute if entity @s[tag=cc_co_ok] run scoreboard players set @s cc_room_id 0',
        'execute if entity @s[tag=cc_co_ok] run scoreboard players set @s cc_room_expire 0',
        'execute if entity @s[tag=cc_co_ok] run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 1 1.0',
        'execute if entity @s[tag=cc_co_ok] run scoreboard players add #global cc_log_seq 1',
        'execute if entity @s[tag=cc_co_ok] run title @s actionbar [{"text":"[HOTEL] ","color":"gold","bold":true},{"text":"チェックアウト完了。客室を解放しました。","color":"green"}]',
        'execute unless entity @s[tag=cc_co_ok] run title @s actionbar [{"text":"[HOTEL] ","color":"gold","bold":true},{"text":"契約中の客室はありません","color":"yellow"}]',
        'tag @s remove cc_co_ok']
    save('hotel_checkout.mcfunction', lines)

    # ---- hotel_expire_tick / hotel_expire ----
    save('hotel_expire_tick.mcfunction', [
        '# Step 4-6: ホテル契約の期限切れ自動チェックアウト (毎tick・全プレイヤー対象)',
        '# 呼び出し: phase4_tick.mcfunction',
        '# 0. 未設定プレイヤーの初期化と、期限未設定の既存契約は 24,000 tick に補完',
        'scoreboard players add @a cc_room_expire 0',
        'execute as @a[scores={cc_room_id=1..,cc_room_expire=0}] run scoreboard players set @s cc_room_expire 24000',
        '# 1. 残り時間を減らす',
        'execute as @a[scores={cc_room_id=1..,cc_room_expire=2..}] run scoreboard players remove @s cc_room_expire 1',
        '# 2. 期限切れ (残り1以下) で自動解放',
        'execute as @a[scores={cc_room_id=1..,cc_room_expire=1}] run function corp_campus:hotel_expire',
    ])
    lines = ['# Step 4-6: 期限切れ契約の自動解放（部屋フラグを空室に戻す）']
    for rid in ids:
        lines.append(f'execute if entity @s[scores={{cc_room_id={rid}}}] run scoreboard players set #room{rid} cc_room_id 0')
    lines += [
        'execute if entity @s[scores={cc_room_id=1..}] run scoreboard players set @s cc_room_id 0',
        'execute if entity @s[scores={cc_room_id=0,cc_room_expire=1..}] run scoreboard players set @s cc_room_expire 0',
        'scoreboard players set @a[scores={cc_room_id=0}] cc_room_expire 0',
        'scoreboard players add #global cc_log_seq 1',
        'playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.6',
        'title @s actionbar [{"text":"[HOTEL] ","color":"gold","bold":true},{"text":"契約期限切れ: 客室を自動解放しました（フロントで再チェックインしてください）","color":"red"}]',
    ]
    save('hotel_expire.mcfunction', lines)

    # ---- hotel_force_checkout: 全室一括強制チェックアウト (管理者コマンド) ----
    lines = ['# Step 4-6: 全室一括強制チェックアウト (管理者コマンド)',
             '# 実行方法: /function corp_campus:hotel_force_checkout']
    for rid in ids:
        lines.append(f'scoreboard players set #room{rid} cc_room_id 0')
    lines += [
        'scoreboard players set @a cc_room_id 0',
        'scoreboard players set @a cc_room_expire 0',
        'scoreboard players add #global cc_log_seq 1',
        'playsound minecraft:block.note_block.chime master @a ~ ~ ~ 1 0.8',
        'tellraw @a [{"text":"[HOTEL] ","color":"gold","bold":true},{"text":"全室を強制チェックアウトしました（契約・期限を全解除）。","color":"green"}]',
    ]
    save('hotel_force_checkout.mcfunction', lines)

    # ---- hotel_lockdown: 全客室扉を閉鎖 (lockdown_start から呼ぶ) ----
    lines = ['# Step 4-6: ロックダウン時の全ホテル客室扉 閉鎖']
    for r in rooms:
        x, y, z = r['door']
        f = r['facing']
        lines.append(f'setblock {x} {y} {z} minecraft:iron_door[facing={f},half=lower,hinge=left,open=false]')
        lines.append(f'setblock {x} {y + 1} {z} minecraft:iron_door[facing={f},half=upper,hinge=left,open=false]')
    save('hotel_lockdown.mcfunction', lines)

    # ---- hotel_deny ----
    save('hotel_deny.mcfunction', [
        '# Step 4-2: 客室扉の権限違い警告（40tickに1回）',
        'scoreboard players set @s cc_door_cd 40',
        'playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.5',
        'title @s actionbar [{"text":"[HOTEL] ","color":"gold","bold":true},{"text":"この客室のキーではありません（フロントでチェックインしてください）","color":"red"}]'])

    # ---- hotel_doors ----
    lines = ['# Step 4-2: ホテル客室扉の開閉判定（cc_room_id 一致の Hotel Guest以上 または Security以上 + カード）',
             '# 呼び出し: hotel_tick.mcfunction']
    for r in rooms:
        rid = r['id']
        x, y, z = r['door']
        f = r['facing']
        # 開錠条件: (cc_role>=3 かつ cc_room_id==部屋ID) または cc_role>=4 (Security以上)。どちらも ICカード所持が必要。
        sel = f'@a[x={x-1},y={y},z={z-1},dx=2,dy=1,dz=2,tag=cc_has_card,scores={{cc_role=3..,cc_room_id={rid}}}]'
        sec = f'@a[x={x-1},y={y},z={z-1},dx=2,dy=1,dz=2,tag=cc_has_card,scores={{cc_role=4..}}]'
        wrong = f'@a[x={x-1},y={y},z={z-1},dx=2,dy=1,dz=2,tag=cc_has_card,scores={{cc_role=3..}}]'
        lines.append(f'# room {rid}')
        # 音は状態が変わる直前に1回だけ鳴らす（状態が続く間は条件が不成立になる）
        lines.append(f'execute unless score #global cc_lockdown matches 1 if entity {sel} if block {x} {y} {z} minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a {x} {y} {z} 0.8 1.0')
        lines.append(f'execute unless score #global cc_lockdown matches 1 if entity {sel} if block {x} {y} {z} minecraft:iron_door[open=false] run setblock {x} {y} {z} minecraft:iron_door[facing={f},half=lower,hinge=left,open=true]')
        lines.append(f'execute unless score #global cc_lockdown matches 1 if entity {sel} if block {x} {y+1} {z} minecraft:iron_door[open=false] run setblock {x} {y+1} {z} minecraft:iron_door[facing={f},half=upper,hinge=left,open=true]')
        lines.append(f'execute unless score #global cc_lockdown matches 1 if entity {sec} if block {x} {y} {z} minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a {x} {y} {z} 0.8 1.0')
        lines.append(f'execute unless score #global cc_lockdown matches 1 if entity {sec} if block {x} {y} {z} minecraft:iron_door[open=false] run setblock {x} {y} {z} minecraft:iron_door[facing={f},half=lower,hinge=left,open=true]')
        lines.append(f'execute unless score #global cc_lockdown matches 1 if entity {sec} if block {x} {y+1} {z} minecraft:iron_door[open=false] run setblock {x} {y+1} {z} minecraft:iron_door[facing={f},half=upper,hinge=left,open=true]')
        lines.append(f'execute unless entity {sel} unless entity {sec} if block {x} {y} {z} minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a {x} {y} {z} 0.8 1.0')
        lines.append(f'execute unless entity {sel} unless entity {sec} if block {x} {y} {z} minecraft:iron_door[open=true] run setblock {x} {y} {z} minecraft:iron_door[facing={f},half=lower,hinge=left,open=false]')
        lines.append(f'execute unless entity {sel} unless entity {sec} if block {x} {y+1} {z} minecraft:iron_door[open=true] run setblock {x} {y+1} {z} minecraft:iron_door[facing={f},half=upper,hinge=left,open=false]')
        lines.append(f'execute as {wrong} unless entity @s[scores={{cc_room_id={rid},cc_role=3..}}] unless entity @s[scores={{cc_role=4..}}] unless score @s cc_door_cd matches 1.. run function corp_campus:hotel_deny')
    save('hotel_doors.mcfunction', lines)


if __name__ == '__main__':
    main()
