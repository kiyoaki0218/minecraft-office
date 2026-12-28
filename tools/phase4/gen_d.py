#!/usr/bin/env python3
# Step 4-3: D棟 地上1〜3F (総合防災センター) と地下B1F/B2F拡張 (独房・集団房・証拠庫・脱出サイロ)
# 出力:
#   datapack/.../function/build_d_above.mcfunction  (地上1F Y64 / 2F Y71 / 3F Y78, 屋根Y84)
#   datapack/.../function/build_d_under_ext.mcfunction (B1F Y56 / B2F Y48 拡張 + 既存MVP接続 + 1F梯子延長)
#   datapack/.../function/d_door_tick.mcfunction    (新設の保安扉: Security以上 + カードで開閉)
#   tools/phase4/lamps_d.json
# 実行順: build_d_base → build_d_above → build_d_under_ext
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '..', '..', 'datapack', 'corp_campus', 'data', 'corp_campus', 'function')

DS = 'minecraft:polished_deepslate'
LGC = 'minecraft:light_gray_concrete'
GC = 'minecraft:gray_concrete'
Q = 'minecraft:smooth_quartz'
PA = 'minecraft:polished_andesite'
AIR = 'minecraft:air'
GLASS = 'minecraft:tinted_glass'
LAMP = 'minecraft:sea_lantern'
RED = 'minecraft:red_concrete'
WATER = 'minecraft:water'
DOOR_FMT = 'minecraft:iron_door[facing={f},half={h},hinge=left,open=false]'
STAIR_N = 'minecraft:oak_stairs[facing=north,half=bottom,shape=straight]'
STAIR_S = 'minecraft:oak_stairs[facing=south,half=bottom,shape=straight]'

D_DOOR_LIST = []     # 新設保安扉 (x, y_lower, z, facing, label)
LAMPS_D = []


class Cmd:
    def __init__(self):
        self.l = []

    def add(self, s):
        self.l.append(s)

    def fill(self, x1, y1, z1, x2, y2, z2, b):
        x1, x2 = min(x1, x2), max(x1, x2)
        y1, y2 = min(y1, y2), max(y1, y2)
        z1, z2 = min(z1, z2), max(z1, z2)
        self.l.append(f'fill {x1} {y1} {z1} {x2} {y2} {z2} {b}')

    def sb(self, x, y, z, b):
        self.l.append(f'setblock {x} {y} {z} {b}')

    def lamp(self, x, y, z, corridor=False):
        self.sb(x, y, z, LAMP)
        if corridor:
            LAMPS_D.append((x, y, z))

    def table(self, x, z, fy):
        self.sb(x, fy + 1, z, 'minecraft:spruce_planks')

    def save(self, name, header, footer=''):
        text = '\n'.join(header + self.l + ['', footer]) + '\n'
        with open(os.path.join(OUT, name), 'w', encoding='utf-8', newline='\n') as f:
            f.write(text)
        print(name, len(self.l), 'commands')


def add_door(c, x, y, z, facing, label, lock=True):
    # lock=True: 壁を抜いて鉄扉 (2高) を設置し、d_door_tick の開閉対象にする。
    # lock=False: 施錠しない出入口 (3高の開口のみ)。
    if not lock:
        c.fill(x, y, z, x, y + 2, z, AIR)
        return
    c.fill(x, y, z, x, y + 1, z, AIR)
    c.sb(x, y, z, DOOR_FMT.format(f=facing, h='lower'))
    c.sb(x, y + 1, z, DOOR_FMT.format(f=facing, h='upper'))
    D_DOOR_LIST.append((x, y, z, facing, label))


# ============================================================ 地上 1F〜3F
def d_stairwell(c, fy, odd, mat, top=False):
    # 階段室: 内部 X=15..18, Z=57..66 (X=14 西壁 / Z=56 北壁 / X=19 東壁は各階で生成)
    if fy > 64:
        c.fill(15, fy, 57, 18, fy, 66, AIR)
    if not top:
        c.fill(15, fy + 6, 57, 18, fy + 6, 66, AIR)
    if odd:
        c.fill(15, fy, 65, 18, fy, 66, mat)
        # 下の階から上がった直後の1段（踊り場と同じ高さ。1Fは置かない）
        if fy > 64:
            c.fill(17, fy, 65, 18, fy, 65, STAIR_S)
        c.fill(19, fy + 1, 65, 19, fy + 3, 66, AIR)
        if not top:
            for i in range(6):
                c.fill(15, fy + 1 + i, 64 - i, 16, fy + 1 + i, 64 - i, STAIR_N)
    else:
        c.fill(15, fy, 57, 18, fy, 58, mat)
        # 下の階から上がった直後の1段
        c.fill(15, fy, 58, 16, fy, 58, STAIR_N)
        c.fill(19, fy + 1, 57, 19, fy + 3, 58, AIR)
        for i in range(6):
            c.fill(17, fy + 1 + i, 59 + i, 18, fy + 1 + i, 59 + i, STAIR_S)


def d_shell(c, fy, floor_no, roof=False):
    height = 5
    cy = fy + 6
    c.fill(-24, fy, 40, 24, fy, 72, PA)
    c.fill(-24, fy + 1, 40, 24, fy + height, 72, AIR)
    c.fill(-24, cy, 40, 24, cy, 72, LGC if roof else Q)
    # 外周壁
    c.fill(-24, fy + 1, 40, -24, fy + height, 72, LGC)
    c.fill(24, fy + 1, 40, 24, fy + height, 72, LGC)
    c.fill(-24, fy + 1, 40, 24, fy + height, 40, LGC)
    c.fill(-24, fy + 1, 72, 24, fy + height, 72, LGC)
    # 窓 (tinted_glass)
    wy1, wy2 = fy + 2, fy + 4
    for a, b in [(-21, -18), (-13, -10), (-8, -5), (5, 8), (12, 15), (18, 21)]:
        c.fill(a, wy1, 40, b, wy2, 40, GLASS)
    for a, b in [(-21, -17), (-13, -9), (-5, -1), (4, 8), (12, 16)]:
        c.fill(a, wy1, 72, b, wy2, 72, GLASS)
    for a, b in [(44, 48), (52, 56), (60, 64)]:
        c.fill(-24, wy1, a, -24, wy2, b, GLASS)
        c.fill(24, wy1, a, 24, wy2, b, GLASS)
    # 外周廊下 (N Z41..44 / S Z68..71 / W X-23..-20 / E X20..23)
    # 中央区画の壁: Z=45, Z=67, X=-19, X=19
    c.fill(-19, fy + 1, 45, 19, fy + height, 45, LGC)
    c.fill(-19, fy + 1, 67, 19, fy + height, 67, LGC)
    c.fill(-19, fy + 1, 45, -19, fy + height, 67, LGC)
    c.fill(19, fy + 1, 45, 19, fy + height, 67, LGC)
    # 中央区画の南北仕切り Z=56 (X-19..19) と階段室の壁 (X=14, Z=56)
    c.fill(-19, fy + 1, 56, 19, fy + height, 56, LGC)
    c.fill(14, fy + 1, 57, 14, fy + height, 66, LGC)
    if floor_no == 1:
        # 1F 主玄関 (北 Z=40, X-2..1) と赤い装飾
        c.fill(-2, fy + 1, 40, 1, fy + 3, 40, AIR)
        c.fill(-3, fy + 4, 40, 2, fy + 4, 40, RED)
    if floor_no == 1:
        # ロビー入口 (北壁 Z=45, X-2..1)
        c.fill(-2, fy + 1, 45, 1, fy + 3, 45, AIR)
    # ロビー/部屋の東西連絡口 (X=19 Z50..51)
    c.fill(19, fy + 1, 50, 19, fy + 3, 51, AIR)
    c.fill(-19, fy + 1, 50, -19, fy + 3, 51, AIR)
    # 廊下照明 (時間帯演出で消灯)
    for x in (-18, -8, 2, 12, 20):
        c.lamp(x, cy, 42, corridor=True)
        c.lamp(x, cy, 69, corridor=True)
    for z in (50, 58, 65):
        c.lamp(-21, cy, z, corridor=True)
        c.lamp(21, cy, z, corridor=True)


def build_above_all():
    # 1F
    fy1 = 64
    c = Cmd()
    d_shell(c, fy1, 1)
    # 受付ロビー／総合防災センター展示 (X-18..18, Z46..55)
    c.fill(-6, fy1 + 1, 47, 2, fy1 + 1, 47, Q)
    c.fill(-6, fy1 + 2, 47, 2, fy1 + 2, 47, 'minecraft:dark_oak_slab[type=bottom]')
    c.sb(-2, fy1 + 1, 48, 'minecraft:lectern[facing=south]')
    c.fill(6, fy1 + 1, 54, 16, fy1 + 3, 54, 'minecraft:black_concrete')
    c.fill(-16, fy1 + 1, 54, -8, fy1 + 3, 54, 'minecraft:black_concrete')
    c.fill(-16, fy1 + 1, 46, -10, fy1 + 1, 46, RED)
    c.table(10, 49, fy1 - 1)
    c.table(14, 49, fy1 - 1)
    c.fill(-18, fy1 + 1, 51, -18, fy1 + 2, 53, 'minecraft:white_wool')
    # 南側3室の仕切りと入口 (南廊下 Z=67 から)
    c.fill(-7, fy1 + 1, 57, -7, fy1 + 5, 66, LGC)
    c.fill(3, fy1 + 1, 57, 3, fy1 + 5, 66, LGC)
    add_door(c, -13, fy1 + 1, 67, 'north', '1F 警備詰所', lock=False)
    add_door(c, -2, fy1 + 1, 67, 'north', '1F 更衣室', lock=False)
    add_door(c, 8, fy1 + 1, 67, 'north', '1F 法務・内部監査分室', lock=False)
    c.fill(-17, fy1 + 1, 58, -14, fy1 + 1, 58, Q)
    c.sb(-16, fy1 + 2, 58, 'minecraft:lectern[facing=south]')
    c.fill(-18, fy1 + 1, 57, -18, fy1 + 2, 59, 'minecraft:iron_block')
    c.fill(-10, fy1 + 1, 65, -8, fy1 + 2, 66, 'minecraft:iron_block')
    c.fill(-17, fy1 + 1, 65, -14, fy1 + 1, 66, 'minecraft:white_wool')
    c.fill(-6, fy1 + 1, 57, -6, fy1 + 2, 63, 'minecraft:iron_block')
    c.fill(-1, fy1 + 1, 57, 2, fy1 + 2, 57, 'minecraft:iron_block')
    c.fill(-4, fy1 + 1, 65, 0, fy1 + 1, 65, 'minecraft:white_wool')
    c.fill(5, fy1 + 1, 58, 10, fy1 + 1, 58, Q)
    c.sb(7, fy1 + 2, 58, 'minecraft:lectern[facing=south]')
    c.fill(4, fy1 + 1, 57, 4, fy1 + 2, 57, 'minecraft:barrel')
    c.table(11, 62, fy1 - 1)
    for x, z in [(0, 50), (-10, 50), (10, 50), (-13, 62), (-2, 62), (8, 62), (-6, 69), (6, 69), (16, 69)]:
        c.lamp(x, fy1 + 6, z)
    d_stairwell(c, fy1, True, PA, top=False)
    # 屋外側の段差: 1F の不要な仮置きなし

    # ---------- 2F (Y=71) ----------
    fy2 = 71
    d_shell(c, fy2, 2)
    # 中央区画 北側: 防災指令室 (X-18..-4) / 会議室 (X-2..18)
    c.fill(-3, fy2 + 1, 46, -3, fy2 + 5, 55, LGC)
    c.fill(-11, fy2 + 1, 45, -10, fy2 + 3, 45, AIR)
    c.fill(8, fy2 + 1, 45, 9, fy2 + 3, 45, AIR)
    # 南側: 防災本部事務室 (X-18..-4) / 内部監査室 (X-2..13)
    c.fill(-3, fy2 + 1, 57, -3, fy2 + 5, 66, LGC)
    add_door(c, -11, fy2 + 1, 67, 'north', '2F 防災本部事務室', lock=False)
    add_door(c, 6, fy2 + 1, 67, 'north', '2F 内部監査室', lock=False)
    # 指令室: モニター壁と指令デスク
    c.fill(-17, fy2 + 1, 54, -6, fy2 + 3, 54, 'minecraft:black_concrete')
    c.fill(-14, fy2 + 1, 50, -8, fy2 + 1, 50, Q)
    c.sb(-11, fy2 + 2, 50, 'minecraft:lectern[facing=north]')
    c.sb(-16, fy2 + 1, 47, RED)
    # 会議室: テーブル
    c.fill(2, fy2 + 1, 50, 10, fy2 + 1, 50, 'minecraft:spruce_planks')
    for x in (2, 10):
        c.lamp(x, fy2 + 5, 50)
    # 事務室・監査室
    c.fill(-16, fy2 + 1, 59, -8, fy2 + 1, 59, Q)
    c.sb(-12, fy2 + 2, 59, 'minecraft:lectern[facing=south]')
    c.fill(-17, fy2 + 1, 57, -17, fy2 + 2, 60, 'minecraft:bookshelf')
    c.fill(0, fy2 + 1, 59, 8, fy2 + 1, 59, Q)
    c.sb(4, fy2 + 2, 59, 'minecraft:lectern[facing=south]')
    c.fill(12, fy2 + 1, 57, 12, fy2 + 2, 60, 'minecraft:bookshelf')
    for x, z in [(-10, 49), (-10, 62), (8, 49), (8, 62)]:
        c.lamp(x, fy2 + 6, z)
    d_stairwell(c, fy2, False, PA, top=False)
    for x, z in [(-12, 45), (-12, 67), (10, 45), (10, 67)]:
        pass

    # ---------- 3F (Y=78) ----------
    fy3 = 78
    d_shell(c, fy3, 3, roof=True)
    # 北: 防災備蓄倉庫 (X-18..-4) / 研修・訓練室 (X-2..18)
    c.fill(-3, fy3 + 1, 46, -3, fy3 + 5, 55, LGC)
    c.fill(-11, fy3 + 1, 45, -10, fy3 + 3, 45, AIR)
    c.fill(8, fy3 + 1, 45, 9, fy3 + 3, 45, AIR)
    c.fill(-17, fy3 + 1, 47, -5, fy3 + 2, 47, 'minecraft:bookshelf')
    c.fill(-17, fy3 + 1, 54, -5, fy3 + 1, 54, 'minecraft:barrel')
    c.fill(0, fy3 + 1, 54, 10, fy3 + 2, 54, 'minecraft:white_wool')
    c.table(6, 50, fy3 - 1)
    # 南: 資機材庫 (X-18..-4) / 機械室 (X-2..13)
    c.fill(-3, fy3 + 1, 57, -3, fy3 + 5, 66, LGC)
    add_door(c, -11, fy3 + 1, 67, 'north', '3F 資機材庫', lock=False)
    add_door(c, 6, fy3 + 1, 67, 'north', '3F 機械室', lock=False)
    c.fill(-17, fy3 + 1, 58, -5, fy3 + 2, 58, 'minecraft:iron_block')
    c.fill(-17, fy3 + 1, 65, -6, fy3 + 1, 65, 'minecraft:barrel')
    c.fill(0, fy3 + 1, 58, 0, fy3 + 2, 60, 'minecraft:iron_block')
    c.fill(4, fy3 + 1, 58, 4, fy3 + 2, 60, 'minecraft:iron_block')
    c.fill(8, fy3 + 1, 58, 8, fy3 + 2, 60, 'minecraft:iron_block')
    for x, z in [(-10, 49), (-10, 62), (8, 49), (8, 62)]:
        c.lamp(x, fy3 + 6, z)
    d_stairwell(c, fy3, True, PA, top=True)
    c.save('build_d_above.mcfunction',
           ['# Step 4-3: D棟 地上1F〜3F (X-24..24, Z40..72, 1F=Y64 / 2F=Y71 / 3F=Y78, 屋根Y84)',
            '# 1F: 受付ロビー・総合防災センター / 警備詰所 / 更衣室 / 法務・内部監査分室',
            '# 2F: 防災指令室 / 会議室 / 防災本部事務室 / 内部監査室',
            '# 3F: 防災備蓄倉庫 / 研修・訓練室 / 資機材庫 / 機械室 / 階段室 (X15..18, Z57..66)',
            '# 実行順: build_d_base → build_d_above → build_d_under_ext',
            '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X', ''],
           'tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-3 D棟 地上1F〜3F 総合防災センター (Y64/71/78) を生成しました。","color":"green"}]')


# ============================================================ 地下 B1F / B2F 拡張
def build_under():
    c = Cmd()
    # ---- B1F (Y=56, 室内57..61, 天井62) 新設フロア・外壁 ----
    c.fill(-24, 56, 40, 7, 56, 72, 'minecraft:polished_diorite')
    c.fill(-24, 57, 40, 7, 61, 72, AIR)
    c.fill(-24, 62, 40, 7, 62, 72, DS)
    c.fill(8, 56, 57, 24, 56, 72, 'minecraft:polished_diorite')
    c.fill(8, 57, 57, 24, 61, 72, AIR)
    c.fill(8, 62, 57, 24, 62, 72, DS)
    c.fill(-24, 63, 40, 7, 63, 72, 'minecraft:stone')
    c.fill(8, 63, 57, 24, 63, 72, 'minecraft:stone')
    c.fill(-24, 56, 40, -24, 62, 72, DS)
    c.fill(-24, 56, 40, 7, 62, 40, DS)
    c.fill(24, 56, 57, 24, 62, 72, DS)
    c.fill(-24, 56, 72, 24, 62, 72, DS)
    # 既存B1Fとの開口 (X=8, Z=47..48)
    c.fill(8, 57, 47, 8, 58, 48, AIR)
    # B1F 南帯の壁 (Z=61) と部屋割り
    c.fill(-23, 57, 61, 23, 61, 61, DS)
    for x in (-19, -10, -2, 6, 13, 20):
        c.fill(x, 57, 61, x, 58, 61, AIR)
    for x in (-15, -6, 2, 10, 17):
        c.fill(x, 57, 62, x, 61, 71, DS)
    # 脱出サイロ (X-23..-18, Z67..72) は下で共通生成
    # B1F 天井照明 (廊下・ホール)
    for x, z in [(-18, 42), (-8, 42), (2, 42), (-18, 50), (-8, 50), (2, 50), (8, 50),
                 (-18, 58), (-8, 58), (2, 58), (8, 58), (16, 58), (20, 58)]:
        c.lamp(x, 62, z, corridor=True)
    for x, z in [(-19, 64), (-10, 66), (-2, 66), (6, 66), (13, 66), (20, 66)]:
        c.lamp(x, 62, z)
    # B1F ホール内の設備 (保安控室/監視補助)
    c.fill(-22, 57, 44, -16, 57, 44, Q)
    c.sb(-19, 58, 44, 'minecraft:lectern[facing=south]')
    c.fill(-23, 57, 41, -23, 58, 43, 'minecraft:iron_block')
    c.fill(-8, 57, 55, -2, 58, 55, 'minecraft:bookshelf')
    c.fill(6, 57, 63, 8, 58, 65, 'minecraft:iron_block')
    c.fill(13, 57, 63, 15, 58, 65, 'minecraft:iron_block')
    c.fill(18, 57, 63, 22, 58, 71, 'minecraft:bookshelf')

    # ---- B2F (Y=48, 室内49..53, 天井54) 新設フロア・外壁 ----
    c.fill(-24, 48, 40, 7, 48, 72, 'minecraft:polished_diorite')
    c.fill(-24, 49, 40, 7, 53, 72, AIR)
    c.fill(-24, 54, 40, 7, 54, 72, DS)
    c.fill(8, 48, 57, 24, 48, 72, 'minecraft:polished_diorite')
    c.fill(8, 49, 57, 24, 53, 72, AIR)
    c.fill(8, 54, 57, 24, 54, 72, DS)
    c.fill(-24, 55, 40, 7, 55, 72, 'minecraft:stone')
    c.fill(8, 55, 57, 24, 55, 72, 'minecraft:stone')
    c.fill(-24, 48, 40, -24, 54, 72, DS)
    c.fill(-24, 48, 40, 7, 54, 40, DS)
    c.fill(24, 48, 57, 24, 54, 72, DS)
    c.fill(-24, 48, 72, 24, 54, 72, DS)
    # 既存B2Fとの開口 (X=8, Z=41..42)
    c.fill(8, 49, 41, 8, 50, 42, AIR)
    # B2F 北側の壁 (Z=45, X-23..3) と独房・集団房の仕切り
    c.fill(-23, 49, 45, 3, 53, 45, DS)
    for x, facing, label in [(-19, 'north', 'B2F 集団房'), (-11, 'north', 'B2F 独房B'),
                              (-5, 'north', 'B2F 独房C'), (1, 'north', 'B2F 独房D')]:
        add_door(c, x, 49, 45, facing, label, lock=True)
    for x in (-14, -8, -2):
        c.fill(x, 49, 46, x, 53, 56, DS)
    c.fill(3, 49, 46, 3, 53, 56, DS)
    # B2F 南帯の壁 (Z=61, X-23..23) と部屋割り
    c.fill(-23, 49, 61, 23, 53, 61, DS)
    # 開口: 保安前室 X-21..-20 / 機械室 X=3 / 予備倉庫 X=20 (鉄扉なし) + 鉄扉3か所
    c.fill(-21, 49, 61, -20, 50, 61, AIR)
    c.fill(3, 49, 61, 3, 50, 61, AIR)
    c.fill(20, 49, 61, 20, 50, 61, AIR)
    add_door(c, -13, 49, 61, 'north', 'B2F 証拠保管庫', lock=True)
    add_door(c, -4, 49, 61, 'north', 'B2F 独房E', lock=True)
    add_door(c, 11, 49, 61, 'north', 'B2F 予備房', lock=True)
    for x in (-17, -8, 0, 7, 16):
        c.fill(x, 49, 62, x, 53, 71, DS)
    # 保安前室と証拠庫の間の壁 Z=67 (X-23..-18 はサイロ北壁で下に生成)
    # B2F 天井照明
    for x, z in [(-18, 42), (-8, 42), (2, 42), (-18, 58), (-8, 58), (2, 58),
                 (12, 58), (20, 58), (5, 48), (5, 54)]:
        c.lamp(x, 54, z, corridor=True)
    c.lamp(-19, 54, 52)
    c.lamp(-11, 54, 51)
    c.lamp(-5, 54, 51)
    c.lamp(1, 54, 51)
    c.lamp(-13, 54, 65)
    c.lamp(-11, 54, 69)
    c.lamp(-4, 54, 65)
    c.lamp(3, 54, 65)
    c.lamp(11, 54, 65)
    c.lamp(20, 54, 65)
    c.lamp(-21, 54, 64)
    # 家具: 集団房 (ベッド6台) / 独房B〜E (ベッド1台ずつ) / 証拠保管庫 (棚) / 予備房・予備倉庫 / 機械室
    for z in (49, 51, 53):
        c.sb(-22, 49, z, 'minecraft:white_bed[facing=east,part=foot]')
        c.sb(-21, 49, z, 'minecraft:white_bed[facing=east,part=head]')
        c.sb(-19, 49, z, 'minecraft:white_bed[facing=east,part=foot]')
        c.sb(-18, 49, z, 'minecraft:white_bed[facing=east,part=head]')
    for x, z in [(-12, 55), (-6, 55), (0, 55), (-5, 70)]:
        c.fill(x, 49, z, x, 49, z, 'minecraft:white_bed[facing=south,part=foot]')
        c.fill(x, 49, z + 1, x, 49, z + 1, 'minecraft:white_bed[facing=south,part=head]') if z + 1 <= 71 else None
    # 証拠保管庫 (X-16..-9, Z62..71)
    for x in (-15, -12, -9):
        c.fill(x, 49, 64, x, 50, 71, 'minecraft:bookshelf')
    c.fill(-16, 49, 62, -14, 49, 62, 'minecraft:barrel')
    # 予備房・予備倉庫・機械室
    c.fill(8, 49, 63, 8, 50, 70, 'minecraft:bookshelf')
    c.fill(17, 49, 63, 17, 50, 70, 'minecraft:bookshelf')
    c.fill(1, 49, 70, 6, 49, 70, 'minecraft:iron_block')
    c.fill(8, 49, 70, 15, 49, 70, 'minecraft:barrel')

    # ---- 脱出サイロ (X-23..-18, Z67..72) 共通: B2F → B1F → 1F ----
    # 内部 X-23..-19, Z68..71 を Y49..69 まで抜く (床・天井を貫通)
    c.fill(-23, 49, 68, -19, 69, 71, AIR)
    # 東壁 X=-18 (Y49..69, Z67..72) / 北壁 Z=67 (X-23..-18, Y49..69)
    c.fill(-18, 49, 67, -18, 69, 72, DS)
    c.fill(-23, 49, 67, -18, 69, 67, DS)
    # 各階の出入口 (北壁 Z=67, X-21..-20): B2F Y49..50 / B1F Y57..58 / 1F Y65..66
    c.fill(-21, 49, 67, -20, 50, 67, AIR)
    c.fill(-21, 57, 67, -20, 58, 67, AIR)
    c.fill(-21, 65, 67, -20, 66, 67, AIR)
    # 梯子 (X=-21, Z=68, 北壁 Z=67 付け: facing=south)。各階の開口の真下に置く。
    for y in range(49, 65):
        c.sb(-21, y, 68, 'minecraft:ladder[facing=south,waterlogged=false]')
    # 1F のサイロ床 (Y=64) は上で抜けている。1F 北側廊下と接続するため Z=67 開口は廊下に面する。

    # ---- B1F ⇄ 1F 既存梯子シャフト延長 (X10..12, Z41..43, 梯子 X=11,Z=42) ----
    c.fill(11, 62, 42, 11, 64, 42, AIR)
    for y in (62, 63, 64):
        c.sb(11, y, 42, 'minecraft:ladder[facing=east,waterlogged=false]')
    # 1F 側のシャフト囲い (Y65..69)
    c.fill(10, 65, 41, 12, 69, 43, DS)
    c.fill(11, 65, 42, 11, 69, 42, AIR)
    c.fill(12, 65, 42, 12, 66, 42, AIR)

    c.save('build_d_under_ext.mcfunction',
           ['# Step 4-3: D棟 B1F/B2F 拡張 (X-24..24, Z40..72) + 既存MVP接続 + 1F梯子延長 + 脱出サイロ',
            '# B1F (Y=56): 保安ホール / 留置管理室 / 証拠品検査室 / 職員休憩室 / 会議室 / 通信設備室 / 防災備蓄庫A',
            '# B2F (Y=48): 集団房 / 独房B〜E / 証拠保管庫 / 保安前室 / 機械室 / 予備房 / 予備倉庫 / 脱出サイロ',
            '# 実行順: build_d_base → build_d_above → build_d_under_ext',
            '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X', ''],
           'tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-3 D棟 地下B1F/B2F拡張 (独房・集団房・証拠庫・脱出サイロ) を生成しました。","color":"green"}]')

    # ---- 新設保安扉の自動開閉 (Security以上 + カード) ----
    lines = ['# Step 4-3: D棟 新設保安扉の開閉 (cc_role >= 4 + カード)',
             '# 呼び出し: phase4_tick.mcfunction (D棟にプレイヤーがいる時のみ)']
    for x, y, z, f, label in D_DOOR_LIST:
        sel = f'@a[x={x-1},y={y},z={z-1},dx=2,dy=1,dz=2,tag=cc_has_card,scores={{cc_role=4..}}]'
        wrong = f'@a[x={x-1},y={y},z={z-1},dx=2,dy=1,dz=2,tag=cc_has_card,scores={{cc_role=..3}}]'
        lines.append(f'# {label}')
        # 音は状態が変わる直前に1回だけ鳴らす（状態が続く間は条件が不成立になる）
        lines.append(f'execute unless score #global cc_lockdown matches 1 if entity {sel} if block {x} {y} {z} minecraft:iron_door[open=false] run playsound minecraft:block.iron_door.open master @a {x} {y} {z} 0.8 1.0')
        lines.append(f'execute unless score #global cc_lockdown matches 1 if entity {sel} if block {x} {y} {z} minecraft:iron_door[open=false] run setblock {x} {y} {z} minecraft:iron_door[facing={f},half=lower,hinge=left,open=true]')
        lines.append(f'execute unless score #global cc_lockdown matches 1 if entity {sel} if block {x} {y+1} {z} minecraft:iron_door[open=false] run setblock {x} {y+1} {z} minecraft:iron_door[facing={f},half=upper,hinge=left,open=true]')
        lines.append(f'execute unless entity {sel} if block {x} {y} {z} minecraft:iron_door[open=true] run playsound minecraft:block.iron_door.close master @a {x} {y} {z} 0.8 1.0')
        lines.append(f'execute unless entity {sel} if block {x} {y} {z} minecraft:iron_door[open=true] run setblock {x} {y} {z} minecraft:iron_door[facing={f},half=lower,hinge=left,open=false]')
        lines.append(f'execute unless entity {sel} if block {x} {y+1} {z} minecraft:iron_door[open=true] run setblock {x} {y+1} {z} minecraft:iron_door[facing={f},half=upper,hinge=left,open=false]')
        lines.append(f'execute as {wrong} unless score @s cc_door_cd matches 1.. run function corp_campus:door_deny')
    with open(os.path.join(OUT, 'd_door_tick.mcfunction'), 'w', encoding='utf-8', newline='\n') as f:
        f.write('\n'.join(lines) + '\n')
    print('d_door_tick.mcfunction', len(D_DOOR_LIST), 'doors')


if __name__ == '__main__':
    build_above_all()
    build_under()
    with open(os.path.join(HERE, 'lamps_d.json'), 'w', encoding='utf-8') as f:
        json.dump(sorted(set(LAMPS_D)), f)
    print('D corridor lamps', len(set(LAMPS_D)))
