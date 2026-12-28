#!/usr/bin/env python3
# Step 4-5: B棟メインEVシャフトの3F〜15F延伸と全17停の elevator_block 設置
# 出力: datapack/.../function/build_elevator.mcfunction
# 実行順: 全建築関数のあと（build_signs / build_room_furniture と同じ扱い）
# シャフト位置: X43..46, Z21..24（内部 X44..45, Z22..23）。1F/2FのMVPシャフトと同座標。
# 停車階（全17停）: B2F=48, B1F=56, 1F=64, 2F=71, 3F=78, 4F=85, 5F=92, 6F=98,
#                 7F=104, 8F=110, 9F=116, 10F=122, 11F=128, 12F=134, 13F=140, 14F=146, 15F=152
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X
import os

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '..', '..', 'datapack', 'corp_campus', 'data', 'corp_campus', 'function')

GRAY = 'minecraft:gray_concrete'
SLAB = 'minecraft:smooth_stone_slab'
PD = 'minecraft:polished_diorite'
AIR = 'minecraft:air'
EV = 'corp_campus:elevator_block'

# (床面Y, 階ラベル, 室内高, シャフトを新設するか)
STOPS = [
    (48, 'B2F', 0, False),
    (56, 'B1F', 0, False),
    (64, '1F', 0, False),
    (71, '2F', 0, False),
    (78, '3F', 4, True),
    (85, '4F', 4, True),
    (92, '5F', 4, True),
    (98, '6F', 4, True),
    (104, '7F', 4, True),
    (110, '8F', 4, True),
    (116, '9F', 4, True),
    (122, '10F', 4, True),
    (128, '11F', 4, True),
    (134, '12F', 4, True),
    (140, '13F', 4, True),
    (146, '14F', 4, True),
    (152, '15F', 5, True),
]

lines = []
HEADER = [
    '# Step 4-5: B棟メインEVシャフト延伸 (3F〜15F) + 全17停 (Y=48..152) の elevator_block 設置',
    '# 参照: docs/corporate_campus_resolution_spec.md 課題1・2 / docs/phase4_layout_plan.md Step 4-5',
    '# 実行方法: /function corp_campus:build_elevator（全建築関数のあと）',
    '# シャフト: X43..46, Z21..24（内部 X44..45, Z22..23）/ 出入口は西壁 X=43, Z22..23',
    '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X',
    '',
]

# --- 1. B2F〜2F（既存MVPシャフト）に停車ブロックを置く ---
lines.append('# --- 1. B2F〜2F: 既存シャフトに elevator_block を設置 (44, Y, 22) ---')
lines.append(f'setblock 44 48 22 {EV}')
# B1F は床がないため 2x2 の仮設停止床を作る（地下プロムナード完成までの仮）
lines.append(f'fill 44 56 22 45 56 23 {PD}')
lines.append(f'setblock 44 56 22 {EV}')
lines.append(f'setblock 44 64 22 {EV}')
lines.append(f'setblock 44 71 22 {EV}')
lines.append('')

# --- 2. 3F〜15F のシャフト ---
for fy, label, h, new_shaft in STOPS:
    if not new_shaft:
        continue
    lines.append(f'# --- {label} (Y={fy}) EVシャフト + 停車ブロック ---')
    top = fy + h
    # 床パッド (2x2)
    lines.append(f'fill 44 {fy} 22 45 {fy} 23 {SLAB}')
    # 外周壁（北 Z=21 / 南 Z=24 / 東 X=46 / 西 X=43）
    lines.append(f'fill 43 {fy + 1} 21 46 {top} 21 {GRAY}')
    lines.append(f'fill 43 {fy + 1} 24 46 {top} 24 {GRAY}')
    lines.append(f'fill 46 {fy + 1} 21 46 {top} 24 {GRAY}')
    lines.append(f'fill 43 {fy + 1} 21 43 {top} 24 {GRAY}')
    # 内部を空気に
    lines.append(f'fill 44 {fy + 1} 22 45 {top} 23 {AIR}')
    # 西壁の出入口 (X=43, Z22..23, 3高)
    lines.append(f'fill 43 {fy + 1} 22 43 {fy + 3} 23 {AIR}')
    # 停車ブロック（1階につき1個：X=44, Y=fy, Z=22）
    lines.append(f'setblock 44 {fy} 22 {EV}')
    lines.append('')

text = '\n'.join(HEADER + lines) + '\n'
with open(os.path.join(OUT, 'build_elevator.mcfunction'), 'w', encoding='utf-8', newline='\n') as f:
    f.write(text)
print('build_elevator.mcfunction', sum(1 for l in lines if l and not l.startswith('#')), 'commands')
