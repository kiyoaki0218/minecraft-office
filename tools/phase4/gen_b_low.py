#!/usr/bin/env python3
# Step 4-1: B棟 1F〜4F フル拡張 (X:40..88, Z:-32..32) の mcfunction を生成する。
# 既存MVP (X:40..64, Z:0..24, Y=64/71) の壁は開口のみ切り、床・壁・家具は壊さない。
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X
import os

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..',
                   'datapack', 'corp_campus', 'data', 'corp_campus', 'function')

LGC = 'minecraft:light_gray_concrete'
Q = 'minecraft:smooth_quartz'
AIR = 'minecraft:air'
GLASS = 'minecraft:tinted_glass'
LAMP = 'minecraft:sea_lantern'
STAIR_N = 'minecraft:oak_stairs[facing=north,half=bottom,shape=straight]'
STAIR_S = 'minecraft:oak_stairs[facing=south,half=bottom,shape=straight]'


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

    def cut(self, x1, z1, x2, z2, fy, y1=1, y2=3):
        self.fill(x1, fy + y1, z1, x2, fy + y2, z2, AIR)

    def lamp(self, x, cy, z):
        self.sb(x, cy, z, LAMP)

    def table(self, x, z, fy):
        self.sb(x, fy + 1, z, 'minecraft:spruce_planks')
        self.sb(x, fy + 2, z, 'minecraft:brown_carpet')

    def save(self, name, header, footer):
        path = os.path.join(OUT, name)
        text = '\n'.join(header + self.l + ['', footer]) + '\n'
        with open(path, 'w', encoding='utf-8', newline='\n') as f:
            f.write(text)
        print(name, len(self.l), 'commands')


def stairwell(c, fy, pitch, odd, mat):
    # 階段室: 内部 X=84..87, Z=-31..-22 / 西壁 X=83（各階で扉開口）
    if fy > 64:
        c.fill(84, fy, -31, 87, fy, -22, AIR)
    # 天井を先に抜いてから階段を置く（最上段の階段を消さないため）
    c.fill(84, fy + 6, -31, 87, fy + 6, -22, AIR)
    # 2本の階段を X で分ける（頭上が上の階の階段とぶつからないように）
    #   奇数階（南踊り場）→上りは北向き: X=84..85
    #   偶数階（北踊り場）→上りは南向き: X=86..87
    if odd:
        c.fill(84, fy, -23, 87, fy, -22, mat)
        # 下の階から上がった直後の1段（踊り場と同じ高さ。1Fは下の階が無いので置かない）
        if fy > 64:
            c.fill(86, fy, -23, 87, fy, -23, STAIR_S)
        for i in range(pitch - 1):
            c.fill(84, fy + 1 + i, -24 - i, 85, fy + 1 + i, -24 - i, STAIR_N)
    else:
        if pitch == 7:
            c.fill(84, fy, -31, 87, fy, -30, mat)
            # 下の階（奇数階）から上がった直後の1段（踊り場の入口マス z=-30）
            c.fill(84, fy, -30, 85, fy, -30, STAIR_N)
            for i in range(6):
                c.fill(86, fy + 1 + i, -29 + i, 87, fy + 1 + i, -29 + i, STAIR_S)
        else:
            c.fill(84, fy, -31, 87, fy, -29, mat)
            c.fill(84, fy, -29, 85, fy, -29, STAIR_N)
            for i in range(5):
                c.fill(86, fy + 1 + i, -28 + i, 87, fy + 1 + i, -28 + i, STAIR_S)
    # 西壁 X=83 の踊り場扉 (3高)
    if odd:
        c.fill(83, fy + 1, -23, 83, fy + 3, -22, AIR)
    else:
        c.fill(83, fy + 1, -31, 83, fy + 3, -30, AIR)


def north_shell(c, fy, cy, floor_mat):
    c.fill(40, fy, -32, 88, fy, -1, floor_mat)
    c.fill(40, fy + 1, -32, 88, fy + 5, -1, AIR)
    c.fill(40, cy, -32, 88, cy, -1, Q)
    c.fill(40, fy + 1, -32, 40, fy + 5, -1, Q)
    c.fill(40, fy + 1, -32, 88, fy + 5, -32, Q)
    c.fill(88, fy + 1, -32, 88, fy + 5, -1, Q)
    for a, b in [(43, 46), (50, 53), (57, 60), (65, 68), (71, 74)]:
        c.fill(a, fy + 2, -32, b, fy + 4, -32, GLASS)
    c.fill(84, fy + 3, -32, 86, fy + 4, -32, GLASS)
    for a, b in [(-30, -27), (-20, -17), (-12, -9)]:
        c.fill(40, fy + 2, a, 40, fy + 4, b, GLASS)
    for a, b in [(-29, -25), (-16, -12), (-9, -6)]:
        c.fill(88, fy + 2, a, 88, fy + 4, b, GLASS)


def north_walls(c, fy, p1, p2, doors):
    # Z=-5: 個室南壁 (X41..78, X84..87) は個別に呼ぶ
    c.fill(41, fy + 1, -5, 78, fy + 5, -5, LGC)
    c.fill(84, fy + 1, -5, 87, fy + 5, -5, LGC)
    # 縦の仕切り壁 p1, p2
    for p in (p1, p2):
        c.fill(p, fy + 1, -31, p, fy + 5, -6, LGC)
    # X=78 (個室/東通路)
    c.fill(78, fy + 1, -31, 78, fy + 5, -5, LGC)
    # X=83 (東通路/階段室・倉庫)
    c.fill(83, fy + 1, -31, 83, fy + 5, -5, LGC)
    # Z=-21 階段室南壁 (X83..88)
    c.fill(83, fy + 1, -21, 88, fy + 5, -21, LGC)
    # Z=-5 壁の扉 (3高・2幅)
    for x in doors:
        c.fill(x, fy + 1, -5, x + 1, fy + 3, -5, AIR)
    # 倉庫扉 (X=83, Z=-11..-10, 2高)
    c.fill(83, fy + 1, -11, 83, fy + 2, -10, AIR)


def east_shell(c, fy, cy, floor_mat, partition_z):
    c.fill(65, fy, 0, 88, fy, 24, floor_mat)
    c.fill(65, fy + 1, 0, 88, fy + 5, 24, AIR)
    c.fill(65, cy, 0, 88, cy, 24, Q)
    c.fill(88, fy + 1, 0, 88, fy + 5, 24, Q)
    c.fill(65, fy + 1, 24, 88, fy + 5, 24, Q)
    # 北壁 (Z=0) は通路 X=65..68 を開け、部屋 X=69..88 だけ壁
    c.fill(69, fy + 1, 0, 88, fy + 5, 0, LGC)
    for a, b in [(2, 7), (14, 19)]:
        c.fill(88, fy + 2, a, 88, fy + 4, b, GLASS)
    # 廊下と部屋の仕切り X=69
    c.fill(69, fy + 1, 1, 69, fy + 5, 23, LGC)
    # 部屋の扉 (3高・2幅)
    for z in (5, 17):
        c.fill(69, fy + 1, z, 69, fy + 3, z + 1, AIR)
    # 部屋の仕切り Z=partition_z
    c.fill(70, fy + 1, partition_z, 87, fy + 5, partition_z, LGC)


def south_shell(c, fy, cy, floor_mat):
    # 南側拡張 (X40..88, Z25..32)。1F/2F を 3F以降と同じ外寸 Z=32 に揃える。
    c.fill(40, fy, 25, 88, fy, 32, floor_mat)
    c.fill(40, fy + 1, 25, 88, fy + 5, 32, AIR)
    c.fill(40, cy, 25, 88, cy, 32, Q)
    c.fill(40, fy + 1, 25, 40, fy + 5, 32, Q)
    c.fill(88, fy + 1, 25, 88, fy + 5, 32, Q)
    c.fill(40, fy + 1, 32, 88, fy + 5, 32, Q)
    # 窓 (南壁 Z=32 / 西壁 X=40 / 東壁 X=88)
    for a, b in [(43, 46), (51, 54), (59, 62), (67, 70), (75, 78), (82, 85)]:
        c.fill(a, fy + 2, 32, b, fy + 4, 32, GLASS)
    c.fill(40, fy + 2, 27, 40, fy + 4, 29, GLASS)
    c.fill(88, fy + 2, 27, 88, fy + 4, 29, GLASS)
    # 南廊下 (Z25..26, X41..87) と部屋の壁 Z=27
    c.fill(41, fy + 1, 27, 87, fy + 5, 27, LGC)
    # 既存の東廊下 (X65..68) から南廊下へ抜ける開口 (既存壁 Z=24)
    c.fill(65, fy + 1, 24, 68, fy + 3, 24, AIR)
    # 部屋の扉 (3高・2幅): X=47 / X=62 / X=78
    for x in (47, 62, 78):
        c.fill(x, fy + 1, 27, x + 1, fy + 3, 27, AIR)
    # 部屋の仕切り X=55 / X=69 (Z28..31)
    c.fill(55, fy + 1, 28, 55, fy + 5, 31, LGC)
    c.fill(69, fy + 1, 28, 69, fy + 5, 31, LGC)
    # 南廊下の照明
    for x in (44, 52, 60, 68, 76, 85):
        c.lamp(x, cy, 26)


def full_shell(c, fy, floor_mat):
    c.fill(40, fy, -32, 88, fy, 32, floor_mat)
    c.fill(40, fy + 1, -32, 88, fy + 5, 32, AIR)
    c.fill(40, fy + 6, -32, 88, fy + 6, 32, Q)
    c.fill(40, fy + 1, -32, 40, fy + 5, 32, Q)
    c.fill(88, fy + 1, -32, 88, fy + 5, 32, Q)
    c.fill(40, fy + 1, -32, 88, fy + 5, -32, Q)
    c.fill(40, fy + 1, 32, 88, fy + 5, 32, Q)
    # 窓
    for a, b in [(43, 46), (50, 53), (57, 60), (66, 69), (73, 76)]:
        c.fill(a, fy + 2, -32, b, fy + 4, -32, GLASS)
    for a, b in [(-29, -26), (-19, -16), (-10, -7), (2, 5), (12, 15), (22, 25)]:
        c.fill(40, fy + 2, a, 40, fy + 4, b, GLASS)
    for a, b in [(-19, -17), (-12, -10), (-5, -3), (2, 4), (9, 11), (16, 18), (23, 25), (29, 30)]:
        c.fill(88, fy + 2, a, 88, fy + 4, b, GLASS)
    for a, b in [(43, 46), (50, 53), (58, 61), (68, 71), (74, 77), (85, 86)]:
        c.fill(a, fy + 2, 32, b, fy + 4, 32, GLASS)


def north_rooms_walls(c, fy):
    # 北側個室 (Z=-31..-26): 部屋壁 Z=-25, 東壁 X=78, 仕切り X=52, X=64
    c.fill(41, fy + 1, -25, 77, fy + 5, -25, LGC)
    c.fill(78, fy + 1, -31, 78, fy + 5, -25, LGC)
    c.fill(52, fy + 1, -31, 52, fy + 5, -26, LGC)
    c.fill(64, fy + 1, -31, 64, fy + 5, -26, LGC)
    for x in (46, 58, 70):
        c.fill(x, fy + 1, -25, x + 1, fy + 3, -25, AIR)


def south_rooms_walls(c, fy):
    # 南側個室 (Z=26..31): 壁 Z=25, 東壁 X=78, 仕切り X=54, X=66
    c.fill(41, fy + 1, 25, 77, fy + 5, 25, LGC)
    c.fill(78, fy + 1, 25, 78, fy + 5, 31, LGC)
    c.fill(54, fy + 1, 26, 54, fy + 5, 31, LGC)
    c.fill(66, fy + 1, 26, 66, fy + 5, 31, LGC)
    for x in (46, 59, 71):
        c.fill(x, fy + 1, 25, x + 1, fy + 3, 25, AIR)


def east_strip_walls(c, fy):
    # 居室帯 X=84..87, Z=-20..31 / 西壁 X=83 (扉あり), 仕切り Z=-14,-7,0,7,14,21,28
    c.fill(83, fy + 1, -20, 83, fy + 5, 31, LGC)
    for z in (-14, -7, 0, 7, 14, 21, 28):
        c.fill(84, fy + 1, z, 87, fy + 5, z, LGC)
    pod_centers = [-17, -10, -3, 3, 10, 17, 24, 30]
    for zc in pod_centers:
        c.fill(83, fy + 1, zc, 83, fy + 2, zc + 1, AIR)
    return pod_centers


def stool_room(c, fy, x_key, z_key):
    # テーブル席 (spruce_planks + brown_carpet) を置く
    c.table(x_key, z_key, fy - 1)


# ---------------------------------------------------------------- 1F 拡張
def build_b1f_ext():
    c = Cmd()
    fy, cy = 64, 70
    north_shell(c, fy, cy, 'minecraft:oak_planks')
    north_walls(c, fy, 52, 64, doors=[45, 57, 70])
    # MVP 1F 北壁 Z=0 の開口 (コンビニ側 X43..44 / 厨房側 X57..58)
    c.fill(43, 65, 0, 44, 67, 0, AIR)
    c.fill(57, 65, 0, 58, 67, 0, AIR)
    # 東側拡張
    east_shell(c, fy, cy, 'minecraft:oak_planks', partition_z=11)
    south_shell(c, fy, cy, 'minecraft:oak_planks')
    stairwell(c, fy, 7, True, 'minecraft:oak_planks')
    # 1F 南側 (Z28..31): 配送・荷捌きセンター (X41..54) / 売店バックヤード (X56..68) / 書店倉庫・事務所 (X70..87)
    c.fill(42, 65, 31, 53, 66, 31, 'minecraft:bookshelf')
    c.fill(42, 65, 30, 46, 65, 30, 'minecraft:barrel')
    c.fill(49, 65, 29, 52, 65, 29, Q)
    c.sb(50, 66, 29, 'minecraft:lectern[facing=north]')
    c.fill(56, 65, 31, 67, 66, 31, 'minecraft:bookshelf')
    c.fill(57, 65, 29, 60, 65, 29, 'minecraft:barrel')
    c.fill(63, 65, 29, 67, 65, 29, 'minecraft:barrel')
    c.fill(71, 65, 31, 85, 66, 31, 'minecraft:bookshelf')
    c.fill(72, 65, 29, 74, 65, 29, Q)
    c.sb(73, 66, 29, 'minecraft:lectern[facing=north]')
    c.fill(80, 65, 29, 84, 65, 29, 'minecraft:barrel')
    for x, z in [(47, 30), (63, 30), (78, 30)]:
        c.lamp(x, cy, z)

    # 照明 (天井 Y=70 に sea_lantern)
    for x in (44, 50, 56, 62, 68, 74, 80, 86):
        c.lamp(x, cy, -3)
    for z in (-29, -22, -15, -8):
        c.lamp(81, cy, z)
    for z in (3, 9, 15, 21):
        c.lamp(66, cy, z)
    for x, z in [(45, -25), (49, -13), (56, -25), (60, -13), (68, -25), (73, -13),
                 (85, -16), (85, -10), (75, 4), (82, 7), (75, 15), (82, 20)]:
        c.lamp(x, cy, z)

    # 厨房② (X41..51, Z-31..-6)
    c.sb(44, 65, -30, 'minecraft:smoker')
    c.sb(45, 65, -30, 'minecraft:cauldron')
    c.sb(46, 65, -30, 'minecraft:iron_block')
    c.sb(49, 65, -30, 'minecraft:smoker')
    c.sb(50, 65, -30, 'minecraft:iron_block')
    c.fill(44, 65, -18, 49, 65, -18, Q)
    c.sb(45, 66, -18, 'minecraft:smoker')
    c.sb(47, 66, -18, 'minecraft:cauldron')
    c.sb(48, 66, -18, 'minecraft:iron_block')
    for z in (-28, -26, -24):
        c.fill(41, 65, z, 41, 66, z, 'minecraft:barrel')

    # 厨房③ (X53..63, Z-31..-6): 弁当・ベーカリー製造
    c.sb(54, 65, -30, 'minecraft:smoker')
    c.sb(55, 65, -30, 'minecraft:iron_block')
    c.sb(56, 65, -30, 'minecraft:cauldron')
    c.sb(60, 65, -30, 'minecraft:smoker')
    c.sb(61, 65, -30, 'minecraft:iron_block')
    c.sb(62, 65, -30, 'minecraft:cauldron')
    c.fill(55, 65, -17, 62, 65, -17, Q)
    c.sb(56, 66, -17, 'minecraft:smoker')
    c.sb(58, 66, -17, 'minecraft:blast_furnace')
    c.sb(60, 66, -17, 'minecraft:cauldron')
    for z in (-28, -26, -24):
        c.fill(63, 65, z, 63, 66, z, 'minecraft:barrel')

    # カフェ＆ベーカリー (X65..77, Z-31..-6)
    c.fill(66, 65, -7, 75, 65, -7, Q)
    c.sb(67, 66, -7, 'minecraft:cauldron')
    c.sb(70, 66, -7, 'minecraft:smoker')
    for z in (-24, -17, -10):
        for x in (68, 73):
            c.table(x, z, fy)
    for z in (-27, -21, -14):
        c.fill(65, 65, z, 65, 66, z, 'minecraft:bookshelf')

    # 倉庫 (X84..87, Z-20..-6)
    for z in range(-19, -14):
        c.fill(87, 65, z, 87, 66, z, 'minecraft:bookshelf')
    c.fill(84, 65, -20, 84, 65, -17, 'minecraft:barrel')

    # 東側 1F: 売店・ドラッグストア (X70..87, Z1..10)
    c.fill(71, 65, 2, 77, 66, 2, 'minecraft:bookshelf')
    c.fill(81, 65, 2, 87, 66, 2, 'minecraft:bookshelf')
    c.fill(72, 65, 8, 77, 66, 8, 'minecraft:bookshelf')
    c.fill(81, 65, 8, 86, 66, 8, 'minecraft:bookshelf')
    c.sb(71, 65, 9, 'minecraft:quartz_stairs[facing=east,half=bottom,shape=straight]')
    c.sb(72, 65, 9, 'minecraft:quartz_stairs[facing=east,half=bottom,shape=straight]')
    # 書店・雑貨 (X70..87, Z12..23)
    for x in (72, 76, 80, 84):
        c.fill(x, 65, 13, x, 66, 22, 'minecraft:bookshelf')
    c.sb(70, 65, 22, 'minecraft:lectern[facing=south]')
    c.fill(70, 65, 14, 70, 65, 15, 'minecraft:dark_oak_slab[type=bottom]')

    c.add('tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-1 B棟1F 拡張 (北:厨房②③・カフェ・倉庫 / 東:売店・書店 / 階段室) を生成しました。","color":"green"}]')
    c.save('build_b1f_ext.mcfunction',
           ['# Step 4-1: B棟1F フル拡張 (北側 X40..88,Z-32..-1 / 東側 X65..88,Z0..24 / 南側 X40..88,Z25..32)',
            '# 既存MVP (X:40..64, Z:0..24) の壁に開口のみ追加。床・内装は残す。',
            '# 実行方法: /function corp_campus:build_b1f_ext （build_b1f の後に実行）',
            '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X', ''],
           '')


# ---------------------------------------------------------------- 2F 拡張
def build_b2f_ext():
    c = Cmd()
    fy, cy = 71, 77
    north_shell(c, fy, cy, 'minecraft:polished_diorite')
    north_walls(c, fy, 56, 68, doors=[47, 61, 72])
    # MVP 2F 壁の開口 (既存客室を避ける)
    c.fill(54, 72, 20, 54, 74, 22, AIR)   # X=54 (EVロビー ⇄ 2F東側空地)
    c.fill(57, 72, 0, 59, 74, 0, AIR)     # Z=0 (2F東側空地 ⇄ 北側拡張)
    c.fill(64, 72, 10, 64, 74, 12, AIR)   # X=64 (2F東側空地 ⇄ 東側拡張)
    east_shell(c, fy, cy, 'minecraft:polished_diorite', partition_z=12)
    south_shell(c, fy, cy, 'minecraft:polished_diorite')
    stairwell(c, fy, 7, False, 'minecraft:polished_diorite')
    # 2F 南側 (Z28..31): 従業員休憩室 (X41..54) / 印刷・コピー室 (X56..68) / クリーニング倉庫 (X70..87)
    c.fill(42, 72, 29, 47, 72, 29, 'minecraft:white_wool')
    c.fill(42, 72, 31, 45, 73, 31, 'minecraft:barrel')
    c.table(50, 31, fy - 1)
    c.fill(57, 72, 31, 66, 73, 31, 'minecraft:bookshelf')
    for x in (58, 61, 64):
        c.fill(x, 72, 29, x, 72, 29, 'minecraft:iron_block')
    c.sb(60, 73, 29, 'minecraft:lectern[facing=north]')
    c.fill(71, 72, 31, 85, 73, 31, 'minecraft:bookshelf')
    c.fill(74, 72, 29, 84, 73, 29, 'minecraft:iron_block')
    for x, z in [(47, 30), (63, 30), (78, 30)]:
        c.lamp(x, cy, z)

    # 照明
    for x in (44, 50, 56, 62, 68, 74, 80, 86):
        c.lamp(x, cy, -3)
    for z in (-29, -22, -15, -8):
        c.lamp(81, cy, z)
    for z in (3, 9, 15, 21):
        c.lamp(66, cy, z)
    for x, z in [(46, -25), (50, -12), (58, -25), (64, -12), (70, -25), (75, -12),
                 (85, -16), (85, -10), (76, 5), (83, 8), (76, 15), (83, 20)]:
        c.lamp(x, cy, z)

    # 医務室 (X41..55, Z-31..-6)
    for z in (-29, -26):
        c.sb(42, 72, z, 'minecraft:white_bed[facing=east,part=foot]')
        c.sb(43, 72, z, 'minecraft:white_bed[facing=east,part=head]')
    c.sb(50, 72, -8, 'minecraft:lectern[facing=south]')
    c.fill(51, 72, -8, 52, 72, -8, 'minecraft:dark_oak_slab[type=bottom]')
    c.fill(55, 72, -31, 55, 74, -27, Q)
    c.sb(54, 72, -30, 'minecraft:cauldron')
    c.sb(49, 72, -16, 'minecraft:white_wool')

    # 書店・雑貨 2F (X57..67, Z-31..-6)
    for z in (-25, -19, -13):
        c.fill(58, 72, z, 64, 73, z, 'minecraft:bookshelf')
    c.sb(58, 72, -8, 'minecraft:lectern[facing=south]')
    c.fill(66, 72, -10, 66, 72, -8, 'minecraft:dark_oak_slab[type=bottom]')

    # カフェ 2F 席 (X69..77, Z-31..-6)
    c.fill(70, 72, -7, 76, 72, -7, Q)
    for z in (-25, -18, -11):
        for x in (71, 75):
            c.table(x, z, fy)
    for z in (-28, -22, -15):
        c.fill(77, 72, z, 77, 73, z, 'minecraft:bookshelf')

    # 倉庫/清掃控室 (X84..87, Z-20..-6)
    for z in range(-19, -14):
        c.fill(87, 72, z, 87, 73, z, 'minecraft:bookshelf')
    c.fill(84, 72, -20, 84, 72, -17, 'minecraft:barrel')

    # 東側 2F: ATM＆両替所 (X70..87, Z1..11)
    for x in (73, 76, 79):
        c.sb(x, 72, 2, 'minecraft:quartz_stairs[facing=south,half=bottom,shape=straight]')
        c.sb(x, 73, 2, 'minecraft:black_concrete')
    c.fill(71, 72, 9, 79, 72, 9, Q)
    c.fill(82, 72, 2, 86, 72, 2, Q)
    c.sb(84, 73, 2, 'minecraft:lectern[facing=north]')
    # クリーニング受付 (X70..87, Z13..23)
    c.fill(71, 72, 16, 80, 72, 16, Q)
    c.fill(72, 74, 21, 80, 74, 21, 'minecraft:iron_bars')
    c.sb(82, 72, 15, 'minecraft:white_wool')
    c.sb(83, 72, 15, 'minecraft:white_wool')
    c.sb(82, 72, 16, 'minecraft:white_wool')
    c.sb(85, 72, 22, 'minecraft:lectern[facing=south]')

    c.add('tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-1 B棟2F 拡張 (北:医務室・書店・カフェ2F / 東:ATM・クリーニング / 階段室) を生成しました。","color":"green"}]')
    c.save('build_b2f_ext.mcfunction',
           ['# Step 4-1: B棟2F フル拡張 (北側 X40..88,Z-32..-1 / 東側 X65..88,Z0..24 / 南側 X40..88,Z25..32)',
            '# 既存MVP 2F (テスト客室 X40..54, Z0..14 / EVロビー) は壊さず、壁に開口を追加。',
            '# 実行方法: /function corp_campus:build_b2f_ext （build_b2f の後に実行）',
            '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X', ''],
           '')


# ---------------------------------------------------------------- 3F 全面
def build_b3f():
    c = Cmd()
    fy, cy = 78, 84
    full_shell(c, fy, 'minecraft:spruce_planks')
    north_rooms_walls(c, fy)
    south_rooms_walls(c, fy)
    # 中央区画 (X46..77, Z-19..19): ジム (X46..65) / 更衣室・ロッカー (X67..77)
    c.fill(45, fy + 1, -20, 78, fy + 5, -20, LGC)
    c.fill(45, fy + 1, -19, 45, fy + 5, 19, LGC)
    c.fill(78, fy + 1, -19, 78, fy + 5, 19, LGC)
    c.fill(45, fy + 1, 20, 78, fy + 5, 20, LGC)
    c.fill(66, fy + 1, -19, 66, fy + 5, 19, LGC)
    # 中央区画の扉
    c.fill(50, fy + 1, -20, 51, fy + 3, -20, AIR)   # 北: ジム
    c.fill(72, fy + 1, -20, 73, fy + 3, -20, AIR)   # 北: 更衣室
    c.fill(55, fy + 1, 20, 56, fy + 3, 20, AIR)     # 南: ジム
    c.fill(72, fy + 1, 20, 73, fy + 3, 20, AIR)     # 南: 更衣室
    c.fill(45, fy + 1, 10, 45, fy + 3, 11, AIR)     # 西: ジム
    c.fill(66, fy + 1, 0, 66, fy + 3, 1, AIR)       # ジム⇄更衣室
    c.fill(78, fy + 1, 10, 78, fy + 3, 11, AIR)     # 東: ジム
    # 階段室 (東側廊下 X79..82 の東). 壁 X=83 と Z=-21 は east_strip_walls / ここで生成
    c.fill(83, fy + 1, -31, 83, fy + 5, -22, LGC)
    c.fill(83, fy + 1, -21, 88, fy + 5, -21, LGC)
    pods = east_strip_walls(c, fy)
    stairwell(c, fy, 7, True, 'minecraft:spruce_planks')

    # 照明
    for x in (44, 52, 60, 68, 76, 82):
        c.lamp(x, cy, -22)
        c.lamp(x, cy, 22)
    for z in (-15, -8, -1, 6, 13, 19):
        c.lamp(42, cy, z)
    for z in (-27, -19, -11, -3, 5, 13, 21):
        c.lamp(81, cy, z)
    for x, z in [(50, -12), (58, -12), (52, 4), (60, 4), (54, 14), (71, -12), (73, 2), (71, 12),
                 (45, -28), (48, -28), (57, -28), (60, -28), (70, -28), (74, -28),
                 (46, 28), (50, 28), (58, 28), (62, 28), (70, 28), (74, 28)]:
        c.lamp(x, cy, z)
    for zc in pods:
        c.lamp(85, cy, zc)

    # ジム (X46..65, Z-19..19)
    c.fill(48, fy + 1, 2, 53, fy + 1, 7, 'minecraft:brown_carpet')
    c.fill(57, fy + 1, 2, 62, fy + 1, 7, 'minecraft:brown_carpet')
    for x in (49, 54, 59, 64):
        c.fill(x, fy + 1, -12, x, fy + 1, -11, 'minecraft:iron_block')
    for x in (49, 54, 59, 64):
        c.fill(x, fy + 1, -5, x, fy + 1, -4, 'minecraft:iron_block')
    for x in (50, 58):
        c.sb(x, fy + 1, 13, 'minecraft:iron_block')
        c.sb(x, fy + 2, 13, 'minecraft:iron_block')
    # 鏡張り (西側内壁)
    c.fill(46, fy + 2, -18, 46, fy + 4, -13, GLASS)
    # 更衣室・ロッカー (X67..77, Z-19..19)
    for z0 in (-16, -8, 0, 8, 16):
        c.fill(67, fy + 1, z0, 67, fy + 2, z0 + 2, 'minecraft:iron_block')
    for z in (-12, 0, 12):
        c.fill(71, fy + 1, z, 74, fy + 1, z, 'minecraft:spruce_planks')
    # ランドリー (X41..51, Z-31..-26)
    for x in (44, 46, 48):
        c.sb(x, fy + 1, -29, 'minecraft:cauldron')
        c.sb(x, fy + 2, -29, 'minecraft:white_wool')
    # リネン室 (X53..63, Z-31..-26)
    c.fill(54, fy + 1, -31, 62, fy + 2, -31, 'minecraft:bookshelf')
    # 備蓄・清掃庫 (X65..77, Z-31..-26)
    c.fill(66, fy + 1, -31, 76, fy + 2, -31, 'minecraft:bookshelf')
    c.fill(66, fy + 1, -27, 68, fy + 1, -27, 'minecraft:barrel')
    # ラウンジ (X41..53, Z26..31)
    c.fill(42, fy + 1, 30, 47, fy + 1, 30, 'minecraft:white_wool')
    c.table(49, 28, fy - 1)
    # 自販機コーナー (X55..65, Z26..31)
    for x in (58, 60, 62):
        c.fill(x, fy + 1, 30, x, fy + 3, 30, 'minecraft:iron_block')
    # トイレ (X67..77, Z26..31)
    c.fill(69, fy + 1, 28, 69, fy + 3, 31, 'minecraft:glass_pane')
    c.fill(73, fy + 1, 28, 73, fy + 3, 31, 'minecraft:glass_pane')
    c.sb(68, fy + 1, 29, 'minecraft:cauldron')
    c.sb(75, fy + 1, 29, 'minecraft:cauldron')
    # 仮眠ポッド (X84..87, 各室 Z=-20..31)
    for zc in pods:
        z_foot = min(zc, 30)
        c.sb(85, fy + 1, z_foot, 'minecraft:white_bed[facing=east,part=foot]')
        c.sb(86, fy + 1, z_foot, 'minecraft:white_bed[facing=east,part=head]')
        c.sb(87, fy + 1, z_foot, 'minecraft:barrel')

    c.add('tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-1 B棟3F (ジム・更衣室・ランドリー・仮眠ポッド・ラウンジ) を生成しました。","color":"green"}]')
    c.save('build_b3f.mcfunction',
           ['# Step 4-1: B棟3F フルフロア (X40..88, Z-32..32, 床Y=78, 室内79..83, 天井84)',
            '# 北: ランドリー・リネン室・備蓄庫 / 中央: フィットネスジム・更衣室 / 南: ラウンジ・自販機・トイレ / 東: 仮眠ポッド',
            '# 階段室 (X84..87, Z-31..-22) は 1F〜15F 共通。',
            '# 実行方法: /function corp_campus:build_b3f',
            '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X', ''],
           '')


# ---------------------------------------------------------------- 4F 全面
def build_b4f():
    c = Cmd()
    fy, cy = 85, 91
    full_shell(c, fy, 'minecraft:oak_planks')
    north_rooms_walls(c, fy)
    south_rooms_walls(c, fy)
    # 中央区画 外周壁 (X46..77, Z-19..19)
    c.fill(45, fy + 1, -20, 78, fy + 5, -20, LGC)
    c.fill(45, fy + 1, -19, 45, fy + 5, 19, LGC)
    c.fill(78, fy + 1, -19, 78, fy + 5, 19, LGC)
    c.fill(45, fy + 1, 20, 78, fy + 5, 20, LGC)
    # 中央居室: 廊下 Z=-2..1、北居室 Z=-19..-4、南居室 Z=3..19
    c.fill(46, fy + 1, -3, 77, fy + 5, -3, LGC)
    c.fill(46, fy + 1, 2, 77, fy + 5, 2, LGC)
    for x in (52, 59, 66, 73):
        c.fill(x, fy + 1, -19, x, fy + 5, -4, LGC)
        c.fill(x, fy + 1, 3, x, fy + 5, 19, LGC)
    # 中央区画の出入り口 (X=45 / X=78 の Z=0..1) と各居室扉
    c.fill(45, fy + 1, 0, 45, fy + 3, 1, AIR)
    c.fill(78, fy + 1, 0, 78, fy + 3, 1, AIR)
    for x in (49, 56, 63, 70, 75):
        c.fill(x, fy + 1, -3, x, fy + 2, -3, AIR)
        c.fill(x, fy + 1, 2, x, fy + 2, 2, AIR)
    # 階段室まわり
    c.fill(83, fy + 1, -31, 83, fy + 5, -22, LGC)
    c.fill(83, fy + 1, -21, 88, fy + 5, -21, LGC)
    pods = east_strip_walls(c, fy)
    stairwell(c, fy, 7, False, 'minecraft:oak_planks')

    # 照明
    for x in (44, 52, 60, 68, 76, 82):
        c.lamp(x, cy, -22)
        c.lamp(x, cy, 22)
    for z in (-15, -8, -1, 6, 13, 19):
        c.lamp(42, cy, z)
    for z in (-27, -19, -11, -3, 5, 13, 21):
        c.lamp(81, cy, z)
    for x in (49, 56, 63, 70):
        c.lamp(x, cy, -10)
        c.lamp(x, cy, 10)
    for x, z in [(45, -28), (48, -28), (57, -28), (60, -28), (70, -28), (74, -28),
                 (46, 28), (50, 28), (58, 28), (62, 28), (70, 28), (74, 28)]:
        c.lamp(x, cy, z)
    for zc in pods:
        c.lamp(85, cy, zc)

    # 中央の社員居室 (北5室・南5室): ベッド・デスク・収納
    xs = [(46, 51), (53, 58), (60, 65), (67, 72), (74, 77)]
    for x1, x2 in xs:
        for z1, z2 in ((-19, -4), (3, 19)):
            c.sb(x1 + 1, fy + 1, z2 - 2, 'minecraft:white_bed[facing=south,part=foot]')
            c.sb(x1 + 1, fy + 1, z2 - 1, 'minecraft:white_bed[facing=south,part=head]')
            c.sb(x2 - 1, fy + 1, z1 + 2, 'minecraft:lectern[facing=south]')
            c.sb(x2, fy + 1, z1 + 2, 'minecraft:dark_oak_slab[type=bottom]')
            c.fill(x2, fy + 1, z1 + 4, x2, fy + 2, z1 + 5, 'minecraft:bookshelf')

    # 北側: シャワー室 (X41..51) / ランドリー (X53..63) / リネン室 (X65..77)
    for x in (43, 46, 49):
        c.fill(x, fy + 2, -31, x, fy + 4, -28, 'minecraft:glass_pane')
        c.sb(x, fy + 1, -29, 'minecraft:cauldron')
    for x in (55, 57, 59, 61):
        c.sb(x, fy + 1, -29, 'minecraft:cauldron')
        c.sb(x, fy + 2, -29, 'minecraft:white_wool')
    c.fill(66, fy + 1, -31, 76, fy + 2, -31, 'minecraft:bookshelf')
    c.fill(66, fy + 1, -27, 69, fy + 1, -27, 'minecraft:barrel')

    # 南側: ラウンジ (X41..53) / 共用キッチン (X55..65) / 倉庫 (X67..77)
    c.fill(42, fy + 1, 30, 47, fy + 1, 30, 'minecraft:white_wool')
    c.table(49, 28, fy - 1)
    c.fill(56, fy + 1, 30, 62, fy + 1, 30, Q)
    c.sb(57, fy + 2, 30, 'minecraft:smoker')
    c.sb(59, fy + 2, 30, 'minecraft:cauldron')
    c.sb(61, fy + 2, 30, 'minecraft:iron_block')
    c.fill(68, fy + 1, 30, 76, fy + 2, 30, 'minecraft:bookshelf')
    c.fill(68, fy + 1, 27, 70, fy + 1, 27, 'minecraft:barrel')

    # 東側の社員個室 (X84..87)
    for zc in pods:
        z_foot = min(zc, 30)
        c.sb(85, fy + 1, z_foot, 'minecraft:white_bed[facing=east,part=foot]')
        c.sb(86, fy + 1, z_foot, 'minecraft:white_bed[facing=east,part=head]')
        c.sb(87, fy + 1, z_foot, 'minecraft:barrel')

    c.add('tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-1 B棟4F (社員レジデンス・シャワー・ランドリー・リネン室・共用キッチン) を生成しました。","color":"green"}]')
    c.save('build_b4f.mcfunction',
           ['# Step 4-1: B棟4F フルフロア (X40..88, Z-32..32, 床Y=85, 室内86..90, 天井91)',
            '# 中央: 社員レジデンス10室 (廊下 Z=-2..1) / 北: シャワー室・ランドリー・リネン室 / 南: ラウンジ・共用キッチン・倉庫 / 東: 社員個室8室',
            '# 実行方法: /function corp_campus:build_b4f',
            '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X', ''],
           '')


if __name__ == '__main__':
    build_b1f_ext()
    build_b2f_ext()
    build_b3f()
    build_b4f()
