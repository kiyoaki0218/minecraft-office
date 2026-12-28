#!/usr/bin/env python3
# Step 4-2: B棟 5F〜15F (ホテル客室 5F〜13F / 温浴スパ 14F / 展望レストラン 15F) の mcfunction を生成する。
# 階高: 5F=92, 6F=98, 7F=104, 8F=110, 9F=116, 10F=122, 11F=128, 12F=134, 13F=140, 14F=146, 15F=152 (6ピッチ)
# 15F のみ室内高5 (153..157)、天井158、屋根159..160。
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '..', '..', 'datapack', 'corp_campus', 'data', 'corp_campus', 'function')

LGC = 'minecraft:light_gray_concrete'
Q = 'minecraft:smooth_quartz'
AIR = 'minecraft:air'
GLASS = 'minecraft:tinted_glass'
LAMP = 'minecraft:sea_lantern'
WATER = 'minecraft:water'
DOOR_L = 'minecraft:iron_door[facing={f},half=lower,hinge=left,open=false]'
DOOR_U = 'minecraft:iron_door[facing={f},half=upper,hinge=left,open=false]'
PLATE = 'minecraft:heavy_weighted_pressure_plate'
STAIR_N = 'minecraft:oak_stairs[facing=north,half=bottom,shape=straight]'
STAIR_S = 'minecraft:oak_stairs[facing=south,half=bottom,shape=straight]'

FLOORS = [(5, 92), (6, 98), (7, 104), (8, 110), (9, 116), (10, 122), (11, 128), (12, 134), (13, 140)]
SPA_FY = 146
TOP_FY = 152

ROOMS = []          # 客室リスト (hotel_rooms.json に出力)
CORRIDOR_LAMPS = []  # 時間帯演出で消灯する廊下照明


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

    def lamp(self, x, y, z):
        self.sb(x, y, z, LAMP)

    def corridor_lamp(self, x, y, z):
        self.lamp(x, y, z)
        CORRIDOR_LAMPS.append((x, y, z))

    def table(self, x, z, fy):
        self.sb(x, fy + 1, z, 'minecraft:spruce_planks')
        self.sb(x, fy + 2, z, 'minecraft:brown_carpet')

    def door(self, x, y, z, facing, open_=False):
        c = Cmd()
        f = facing
        if open_:
            c.sb(x, y, z, f'minecraft:iron_door[facing={f},half=lower,hinge=left,open=true]')
            c.sb(x, y + 1, z, f'minecraft:iron_door[facing={f},half=upper,hinge=left,open=true]')
        else:
            c.sb(x, y, z, DOOR_L.format(f=f))
            c.sb(x, y + 1, z, DOOR_U.format(f=f))
        return c

    def save(self, name, header, footer=''):
        text = '\n'.join(header + self.l + ['', footer]) + '\n'
        with open(os.path.join(OUT, name), 'w', encoding='utf-8', newline='\n') as f:
            f.write(text)
        print(name, len(self.l), 'commands')


def shell(c, fy, mat, height):
    # height = 室内高 (fy+1 .. fy+height)。天井スラブは fy+height+1。
    cy = fy + height + 1
    c.fill(40, fy, -32, 88, fy, 32, mat)
    c.fill(40, fy + 1, -32, 88, fy + height, 32, AIR)
    c.fill(40, cy, -32, 88, cy, 32, Q)
    c.fill(40, fy + 1, -32, 40, fy + height, 32, Q)
    c.fill(88, fy + 1, -32, 88, fy + height, 32, Q)
    c.fill(40, fy + 1, -32, 88, fy + height, -32, Q)
    c.fill(40, fy + 1, 32, 88, fy + height, 32, Q)
    wy1, wy2 = fy + 2, fy + 4
    for a, b in [(43, 46), (50, 53), (57, 60), (66, 69), (73, 76)]:
        c.fill(a, wy1, -32, b, wy2, -32, GLASS)
    for a, b in [(-29, -26), (-19, -16), (-10, -7), (2, 5), (12, 15), (22, 25)]:
        c.fill(40, wy1, a, 40, wy2, b, GLASS)
    for a, b in [(-19, -17), (-12, -10), (-5, -3), (2, 4), (9, 11), (16, 18), (23, 25), (29, 30)]:
        c.fill(88, wy1, a, 88, wy2, b, GLASS)
    for a, b in [(43, 46), (50, 53), (58, 61), (68, 71), (74, 77), (85, 86)]:
        c.fill(a, wy1, 32, b, wy2, 32, GLASS)


def stairwell6(c, fy, odd, top=False):
    # 階段室: 内部 X=84..87, Z=-31..-22 / 西壁 X=83 に踊り場扉
    c.fill(84, fy, -31, 87, fy, -22, AIR)
    if not top:
        c.fill(84, fy + 5, -31, 87, fy + 5, -22, AIR)
    if odd:
        c.fill(84, fy, -23, 87, fy, -22, LGC)
        # 下の階（偶数階の階段）から上がった直後の1段。踊り場と同じ高さでつなぐ（ジャンプ不要）。
        c.fill(86, fy, -23, 87, fy, -23, STAIR_S)
        c.fill(83, fy + 1, -23, 83, fy + 3, -22, AIR)
        if not top:
            for i in range(5):
                c.fill(84, fy + 1 + i, -24 - i, 85, fy + 1 + i, -24 - i, STAIR_N)
    else:
        c.fill(84, fy, -31, 87, fy, -29, LGC)
        # 下の階（奇数階の階段）から上がった直後の1段。踊り場と同じ高さでつなぐ（ジャンプ不要）。
        c.fill(84, fy, -29, 85, fy, -29, STAIR_N)
        c.fill(83, fy + 1, -31, 83, fy + 3, -30, AIR)
        for i in range(5):
            c.fill(86, fy + 1 + i, -28 + i, 87, fy + 1 + i, -28 + i, STAIR_S)


def floor_layout(c, fy):
    # 外周廊下 (北 Z-24..-21 / 南 Z21..24 / 西 X41..44 / 東 X79..82)
    # 中央区画 X46..77, Z-19..19 (壁 X=45, X=78, Z=-20, Z=20)
    # 北室帯 Z-31..-26 (壁 Z=-25), 南室帯 Z26..31 (壁 Z=25)
    c.fill(41, fy + 1, -25, 77, fy + 4, -25, LGC)
    c.fill(53, fy + 1, -31, 53, fy + 4, -26, LGC)
    c.fill(64, fy + 1, -31, 64, fy + 4, -26, LGC)
    c.fill(78, fy + 1, -31, 78, fy + 4, -25, LGC)
    c.fill(41, fy + 1, 25, 77, fy + 4, 25, LGC)
    c.fill(54, fy + 1, 26, 54, fy + 4, 31, LGC)
    c.fill(66, fy + 1, 26, 66, fy + 4, 31, LGC)
    c.fill(78, fy + 1, 25, 78, fy + 4, 31, LGC)
    # 中央区画の外周壁
    c.fill(45, fy + 1, -19, 45, fy + 4, 19, LGC)
    c.fill(78, fy + 1, -19, 78, fy + 4, 19, LGC)
    c.fill(45, fy + 1, -20, 78, fy + 4, -20, LGC)
    c.fill(45, fy + 1, 20, 78, fy + 4, 20, LGC)
    # 中央区画入口 (西 X=45 Z=0..1 / 東 X=78 Z=0..1)
    c.fill(45, fy + 1, 0, 45, fy + 3, 1, AIR)
    c.fill(78, fy + 1, 0, 78, fy + 3, 1, AIR)
    # 東側サービス帯 (X=84..87, Z-20..31) と西壁 X=83
    c.fill(83, fy + 1, -31, 83, fy + 4, -21, LGC)   # 階段室 西壁
    c.fill(83, fy + 1, -21, 88, fy + 4, -21, LGC)   # 階段室 南壁
    c.fill(83, fy + 1, -20, 83, fy + 4, 31, LGC)
    c.fill(84, fy + 1, 0, 87, fy + 4, 0, LGC)
    c.fill(79, fy + 1, 25, 82, fy + 4, 25, LGC)     # 東廊下の南端を閉じる
    # 東帯の扉 (リネン室 Z-20..-1 / 売店・製氷 Z1..31)
    c.fill(83, fy + 1, -11, 83, fy + 2, -10, AIR)
    c.fill(83, fy + 1, 15, 83, fy + 2, 16, AIR)


def corridor_lamps(c, fy, top=False):
    cy = fy + 6 if top else fy + 5
    for x in (44, 52, 60, 68, 76, 82):
        c.corridor_lamp(x, cy, -22)
        c.corridor_lamp(x, cy, 22)
    for z in (-15, -8, 6, 13, 19):
        c.corridor_lamp(42, cy, z)
    for z in (-27, -19, -11, 5, 13, 21):
        c.corridor_lamp(81, cy, z)
    for x in (49, 57, 65, 73):
        c.corridor_lamp(x, cy, 0)


def north_suite(c, fy, x1, x2, z_in, rid, facing='south'):
    # 北室帯 (Z-31..-26): ベッド2台 + テーブル + デスク
    for zi in (-29, -27):
        c.sb(x1 + 2, fy + 1, zi, 'minecraft:white_bed[facing=east,part=foot]')
        c.sb(x1 + 3, fy + 1, zi, 'minecraft:white_bed[facing=east,part=head]')
    c.table(x2 - 2, -28, fy - 1)
    c.sb(x2 - 1, fy + 1, -30, 'minecraft:lectern[facing=south]')
    c.sb(x1 + 1, fy + 1, -30, 'minecraft:barrel')
    c.lamp((x1 + x2) // 2, fy + 5, -28)
    c.fill(x1 + 1, fy + 1, -26, x1 + 2, fy + 1, -26, 'minecraft:brown_carpet')


def south_suite(c, fy, x1, x2):
    for zi in (27, 29):
        c.sb(x1 + 2, fy + 1, zi, 'minecraft:white_bed[facing=east,part=foot]')
        c.sb(x1 + 3, fy + 1, zi, 'minecraft:white_bed[facing=east,part=head]')
    c.table(x2 - 2, 28, fy - 1)
    c.sb(x2 - 1, fy + 1, 27, 'minecraft:lectern[facing=north]')
    c.sb(x1 + 1, fy + 1, 31, 'minecraft:barrel')
    c.lamp((x1 + x2) // 2, fy + 5, 28)
    c.fill(x1 + 1, fy + 1, 31, x1 + 2, fy + 1, 31, 'minecraft:brown_carpet')


def central_room(c, fy, x1, x2, z1, z2, north):
    # 中央区画の客室 (廊下 Z-2..1 の北側/南側)
    if north:
        c.sb(x1 + 1, fy + 1, z2 - 2, 'minecraft:white_bed[facing=south,part=foot]')
        c.sb(x1 + 1, fy + 1, z2 - 1, 'minecraft:white_bed[facing=south,part=head]')
        c.sb(x1 + 4, fy + 1, z2 - 2, 'minecraft:white_bed[facing=south,part=foot]')
        c.sb(x1 + 4, fy + 1, z2 - 1, 'minecraft:white_bed[facing=south,part=head]')
        c.sb(x2 - 1, fy + 1, z1 + 2, 'minecraft:lectern[facing=south]')
        c.sb(x2, fy + 1, z1 + 2, 'minecraft:dark_oak_slab[type=bottom]')
        c.fill(x2, fy + 1, z1 + 4, x2, fy + 2, z1 + 5, 'minecraft:bookshelf')
    else:
        c.sb(x1 + 1, fy + 1, z1 + 1, 'minecraft:white_bed[facing=south,part=foot]')
        c.sb(x1 + 1, fy + 1, z1 + 2, 'minecraft:white_bed[facing=south,part=head]')
        c.sb(x1 + 4, fy + 1, z1 + 1, 'minecraft:white_bed[facing=south,part=foot]')
        c.sb(x1 + 4, fy + 1, z1 + 2, 'minecraft:white_bed[facing=south,part=head]')
        c.sb(x2 - 1, fy + 1, z2 - 1, 'minecraft:lectern[facing=north]')
        c.sb(x2, fy + 1, z2 - 1, 'minecraft:dark_oak_slab[type=bottom]')
        c.fill(x2, fy + 1, z2 - 5, x2, fy + 2, z2 - 4, 'minecraft:bookshelf')
    c.lamp((x1 + x2) // 2, fy + 5, (z1 + z2) // 2)
    c.fill(x1 + 1, fy + 1, (z1 + z2) // 2, x1 + 2, fy + 1, (z1 + z2) // 2, 'minecraft:brown_carpet')


def east_service(c, fy):
    # リネン室 (X84..87, Z-20..-1)
    c.fill(84, fy + 1, -20, 84, fy + 2, -16, 'minecraft:barrel')
    c.fill(87, fy + 1, -9, 87, fy + 2, -3, 'minecraft:bookshelf')
    c.fill(86, fy + 1, -19, 86, fy + 1, -18, 'minecraft:white_wool')
    c.lamp(85, fy + 5, -15)
    c.lamp(85, fy + 5, -5)
    # 売店・製氷・自販機 (X84..87, Z1..31)
    for z in (6, 12, 18):
        c.fill(87, fy + 1, z, 87, fy + 2, z + 1, 'minecraft:iron_block')
    c.fill(84, fy + 1, 24, 84, fy + 2, 28, 'minecraft:barrel')
    c.lamp(85, fy + 5, 8)
    c.lamp(85, fy + 5, 20)
    c.lamp(85, fy + 5, 28)


def register_room(rid, floor_no, fy, typ, x, z, facing):
    ROOMS.append({'id': rid, 'floor': floor_no, 'fy': fy, 'type': typ,
                  'door': [x, fy + 1, z], 'facing': facing})


def hotel_floor(floor_no, fy):
    c = Cmd()
    odd = (floor_no % 2 == 1)
    mat = 'minecraft:oak_planks'
    shell(c, fy, mat, 4)
    floor_layout(c, fy)
    stairwell6(c, fy, odd)
    corridor_lamps(c, fy)
    east_service(c, fy)
    lobby = (floor_no == 5)

    # --- 北側3室 (Z-31..-26, 壁 Z=-25) ---
    # 5F: 501..506 は全室スタンダード。
    # 6F〜13F: X01〜X09=スタンダード、X10〜X12=西側スイート。
    #   X10=北西スイート(X41..51) / X11=南西スイート(X41..53) / X12=中央西スイート(X46..55, Z-19..-4)
    north_suites = [(41, 51, 46), (53, 63, 58), (65, 77, 71)]
    south_suites = [(41, 53, 47), (55, 65, 60), (67, 77, 72)]
    for i, (x1, x2, dx) in enumerate(north_suites):
        c.fill(dx, fy + 1, -25, dx, fy + 2, -25, AIR)
        c.fill(dx, fy + 1, -25, dx, fy + 2, -25, AIR)
        c.sb(dx, fy + 1, -25, DOOR_L.format(f='south'))
        c.sb(dx, fy + 2, -25, DOOR_U.format(f='south'))
        north_suite(c, fy, x1, x2, -25, 0)
        if lobby:
            register_room(501 + i, 5, fy, 'standard', dx, -25, 'south')
        elif i == 0:
            # X10 北西スイート
            register_room(floor_no * 100 + 10, floor_no, fy, 'suite', dx, -25, 'south')
            c.fill(45, fy + 1, -30, 48, fy + 1, -30, 'minecraft:white_wool')
        else:
            rid = floor_no * 100 + (i if i == 1 else 2)
            register_room(rid, floor_no, fy, 'standard', dx, -25, 'south')
    for i, (x1, x2, dx) in enumerate(south_suites):
        c.sb(dx, fy + 1, 25, DOOR_L.format(f='north'))
        c.sb(dx, fy + 2, 25, DOOR_U.format(f='north'))
        south_suite(c, fy, x1, x2)
        if lobby:
            register_room(504 + i, 5, fy, 'standard', dx, 25, 'north')
        elif i == 0:
            # X11 南西スイート
            register_room(floor_no * 100 + 11, floor_no, fy, 'suite', dx, 25, 'north')
            c.fill(45, fy + 1, 30, 49, fy + 1, 30, 'minecraft:white_wool')
        else:
            rid = floor_no * 100 + (i if i == 1 else 2) + 2
            register_room(rid, floor_no, fy, 'standard', dx, 25, 'north')

    if lobby:
        build_lobby(c, fy)
    else:
        # --- 中央区画: 廊下 Z-2..1 / 北3室・南3室 ---
        c.fill(46, fy + 1, -3, 77, fy + 4, -3, LGC)
        c.fill(46, fy + 1, 2, 77, fy + 4, 2, LGC)
        for x in (56, 67):
            c.fill(x, fy + 1, -19, x, fy + 4, -4, LGC)
            c.fill(x, fy + 1, 3, x, fy + 4, 19, LGC)
        for i, (x1, x2) in enumerate([(46, 55), (57, 66), (68, 77)]):
            dx = [50, 61, 72][i]
            c.sb(dx, fy + 1, -3, DOOR_L.format(f='south'))
            c.sb(dx, fy + 2, -3, DOOR_U.format(f='south'))
            c.sb(dx, fy + 1, 2, DOOR_L.format(f='north'))
            c.sb(dx, fy + 2, 2, DOOR_U.format(f='north'))
            central_room(c, fy, x1, x2, -19, -4, True)
            central_room(c, fy, x1, x2, 3, 19, False)
            # 中央北: #1=X12(西側スイート) / #2=X05 / #3=X06
            if i == 0:
                register_room(floor_no * 100 + 12, floor_no, fy, 'suite', dx, -3, 'south')
                c.fill(48, fy + 1, -17, 52, fy + 1, -17, 'minecraft:white_wool')
            else:
                register_room(floor_no * 100 + 4 + i, floor_no, fy, 'standard', dx, -3, 'south')
            # 中央南: #1=X07 / #2=X08 / #3=X09
            register_room(floor_no * 100 + 7 + i, floor_no, fy, 'standard', dx, 2, 'north')

    footer = 'tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-2 B棟' + str(floor_no) + 'F ' + ('ホテルフロント・スタンダード6室' if lobby else 'ホテル客室12室（スタンダード9・スイート3）') + ' を生成しました。","color":"green"}]'
    c.save(f'build_b{floor_no}f.mcfunction',
           [f'# Step 4-2: B棟{floor_no}F ホテル' + ('フロントロビー' if lobby else '客室フロア') + f' (X40..88, Z-32..32, 床Y={fy}, 室内{fy+1}..{fy+4}, 天井{fy+5})',
            '# 客室扉は iron_door。cc_room_id 一致の Hotel Guest 以上、または Security 以上のカードで開く（hotel_doors.mcfunction）。',
            f'# 実行方法: /function corp_campus:build_b{floor_no}f',
            '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X', ''],
           footer)


def build_lobby(c, fy):
    # 5F 中央区画 = フロントロビー (X46..77, Z-19..19)
    zl = fy + 1
    # 受付カウンター (Z=-8) と背面棚 (Z=-11)
    c.fill(58, zl, -8, 68, zl, -8, Q)
    c.fill(58, zl + 1, -8, 68, zl + 1, -8, 'minecraft:dark_oak_slab[type=bottom]')
    c.fill(58, zl, -12, 68, zl + 2, -12, 'minecraft:bookshelf')
    c.sb(62, zl, -9, 'minecraft:lectern[facing=north]')
    # チェックイン / チェックアウト用プレート (カウンター前)
    c.sb(64, zl, -5, PLATE)
    c.sb(62, zl, -5, PLATE)
    # 待合ラウンジ (西側)
    c.fill(48, zl, 6, 54, zl, 6, 'minecraft:white_wool')
    c.fill(48, zl, 12, 54, zl, 12, 'minecraft:white_wool')
    c.table(51, 9, fy)
    c.table(56, 9, fy)
    # 荷物置き場
    c.fill(74, zl, -17, 76, zl + 1, -15, 'minecraft:barrel')
    # 観葉植物がわり
    c.sb(47, zl, -18, 'minecraft:oak_planks')
    c.sb(76, zl, 18, 'minecraft:oak_planks')
    # 照明
    for x, z in [(50, -14), (60, -14), (72, -14), (50, -2), (60, 0), (72, 0), (50, 10), (62, 10), (74, 10), (60, 16), (72, 16)]:
        c.lamp(x, fy + 5, z)


def build_spa():
    fy = SPA_FY
    c = Cmd()
    shell(c, fy, 'minecraft:spruce_planks', 4)
    floor_layout(c, fy)
    stairwell6(c, fy, False)  # 14F 偶数
    corridor_lamps(c, fy)
    # 東帯: タオル・リネン (Z-20..-1) / ドリンク自販機 (Z1..31)
    c.fill(84, fy + 1, -20, 84, fy + 2, -16, 'minecraft:barrel')
    c.fill(86, fy + 1, -19, 86, fy + 1, -17, 'minecraft:white_wool')
    c.fill(87, fy + 1, -10, 87, fy + 2, -3, 'minecraft:bookshelf')
    c.lamp(85, fy + 5, -15)
    c.lamp(85, fy + 5, -5)
    for z in (5, 11, 17):
        c.fill(87, fy + 1, z, 87, fy + 2, z + 1, 'minecraft:iron_block')
    c.lamp(85, fy + 5, 10)
    c.lamp(85, fy + 5, 24)

    # 北帯: 受付 (X41..51) / 脱衣所A (X53..63) / 脱衣所B (X65..77)
    for dx in (46, 58, 71):
        c.fill(dx, fy + 1, -25, dx + 1, fy + 3, -25, AIR)
    # 受付カウンター
    c.fill(42, fy + 1, -30, 48, fy + 1, -30, Q)
    c.sb(45, fy + 2, -30, 'minecraft:lectern[facing=south]')
    c.fill(50, fy + 1, -31, 50, fy + 2, -28, 'minecraft:bookshelf')
    # 脱衣所A: ロッカーとベンチ
    for z in (-30, -28):
        c.fill(54, fy + 1, z, 62, fy + 2, z, 'minecraft:iron_block')
    c.fill(56, fy + 1, -27, 60, fy + 1, -27, 'minecraft:white_wool')
    c.fill(55, fy + 1, -31, 55, fy + 1, -31, 'minecraft:cauldron')
    # 脱衣所B
    for z in (-30, -28):
        c.fill(66, fy + 1, z, 76, fy + 2, z, 'minecraft:iron_block')
    c.fill(69, fy + 1, -27, 73, fy + 1, -27, 'minecraft:white_wool')
    c.fill(77, fy + 1, -31, 77, fy + 1, -31, 'minecraft:cauldron')

    # 南帯: 休憩ラウンジ (X41..53) / 水風呂・シャワー (X55..65) / 展望ラウンジ (X67..77)
    for dx in (47, 60, 72):
        c.fill(dx, fy + 1, 25, dx + 1, fy + 3, 25, AIR)
    c.fill(42, fy + 1, 28, 46, fy + 1, 28, 'minecraft:white_wool')
    c.table(49, 29, fy - 1)
    c.table(52, 29, fy - 1)
    # シャワー・水風呂
    c.fill(56, fy + 1, 27, 56, fy + 2, 31, 'minecraft:glass_pane')
    c.fill(60, fy + 1, 27, 60, fy + 2, 31, 'minecraft:glass_pane')
    for x in (57, 59, 62, 64):
        c.sb(x, fy + 1, 30, 'minecraft:cauldron')
    c.fill(57, fy + 1, 27, 58, fy + 1, 27, WATER)
    # 展望ラウンジ
    c.fill(68, fy + 1, 29, 72, fy + 1, 29, 'minecraft:white_wool')
    c.fill(74, fy + 1, 29, 76, fy + 1, 29, 'minecraft:white_wool')
    c.table(70, 27, fy - 1)
    c.table(75, 27, fy - 1)

    # 中央区画: 大浴場 (X46..65) / サウナ (X67..77 北) / リラクゼーション (X67..77 南)
    # 入口: 北 Z=-20 X50..51 (大浴場), 南 Z=20 X72..73 (リラクゼーション), 西 X=45 Z0..1, 東 X=78 Z0..1
    c.fill(50, fy + 1, -20, 51, fy + 3, -20, AIR)
    c.fill(72, fy + 1, 20, 73, fy + 3, 20, AIR)
    c.fill(46, fy + 1, -19, 46, fy + 4, -19, LGC)
    c.fill(46, fy + 1, 19, 46, fy + 4, 19, LGC)
    # 大浴場とサウナ/リラクゼーションの仕切り X=66 (Z=-19..19)
    c.fill(66, fy + 1, -19, 66, fy + 4, 19, LGC)
    c.fill(66, fy + 1, -1, 66, fy + 3, 1, AIR)   # 大浴場 ⇄ サウナ前
    # サウナ (Z-19..-1) とリラクゼーション (Z1..19) の仕切り Z=0
    c.fill(67, fy + 1, 0, 77, fy + 4, 0, LGC)
    c.fill(67, fy + 1, 0, 70, fy + 3, 0, AIR)
    # 東口 (X=78 Z0..1) はサウナ/リラクゼーション境界付近 → リラクゼーション側へ
    # 浴槽 (X49..62, Z-10..10)
    c.fill(49, fy + 1, -10, 62, fy + 1, 10, WATER)
    c.fill(48, fy + 1, -11, 48, fy + 1, 11, 'minecraft:light_blue_concrete')
    c.fill(63, fy + 1, -11, 63, fy + 1, 11, 'minecraft:light_blue_concrete')
    c.fill(48, fy + 1, -11, 63, fy + 1, -11, 'minecraft:light_blue_concrete')
    c.fill(48, fy + 1, 11, 63, fy + 1, 11, 'minecraft:light_blue_concrete')
    # 洗い場 (北壁沿い)
    for x in range(48, 64, 3):
        c.sb(x, fy + 1, -17, 'minecraft:cauldron')
        c.sb(x + 1, fy + 1, -17, 'minecraft:white_wool')
    # サウナ
    c.fill(68, fy + 1, -17, 76, fy + 1, -17, 'minecraft:spruce_planks')
    c.fill(68, fy + 2, -17, 76, fy + 2, -17, 'minecraft:spruce_planks')
    c.fill(68, fy + 1, -14, 68, fy + 2, -4, 'minecraft:spruce_planks')
    c.fill(70, fy + 1, -6, 74, fy + 1, -6, 'minecraft:magma_block')
    c.fill(67, fy + 1, -19, 67, fy + 2, -19, 'minecraft:spruce_planks')
    c.fill(77, fy + 1, -19, 77, fy + 2, -19, 'minecraft:spruce_planks')
    # リラクゼーション (寝台風ラウンジャー)
    for x in (69, 72, 75):
        c.fill(x, fy + 1, 5, x, fy + 1, 9, 'minecraft:white_wool')
        c.fill(x, fy + 2, 5, x, fy + 2, 5, 'minecraft:white_wool')
    c.table(70, 14, fy - 1)
    c.table(75, 14, fy - 1)

    # 照明
    for x, z in [(45, -28), (48, -28), (57, -28), (60, -28), (70, -28), (74, -28),
                 (46, 28), (50, 28), (58, 28), (62, 28), (70, 28), (74, 28),
                 (52, -14), (56, -4), (52, 4), (60, 8), (70, -12), (73, -6), (71, 8), (74, 16)]:
        c.lamp(x, fy + 5, z)

    c.save('build_b14f.mcfunction',
           ['# Step 4-2: B棟14F 温浴スパ (X40..88, Z-32..32, 床Y=146, 室内147..150, 天井151)',
            '# 大浴場・サウナ・リラクゼーション・受付・脱衣所・水風呂・展望ラウンジ',
            '# 実行方法: /function corp_campus:build_b14f',
            '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X', ''],
           'tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-2 B棟14F 温浴スパ (大浴場・サウナ・リラクゼーション) を生成しました。","color":"green"}]')


def build_top():
    fy = TOP_FY
    c = Cmd()
    height = 5
    shell(c, fy, 'minecraft:spruce_planks', height)
    # 屋根 (159..160)
    c.fill(40, fy + height + 2, -32, 88, fy + height + 3, 32, LGC)
    floor_layout(c, fy)
    stairwell6(c, fy, True, top=True)
    corridor_lamps(c, fy, top=True)
    # 東帯サービス
    east_service(c, fy)

    # 北帯: レストラン厨房 (X41..51) / VIP個室 (X53..63) / バーラウンジ (X65..77)
    for dx in (46, 58, 71):
        c.fill(dx, fy + 1, -25, dx + 1, fy + 3, -25, AIR)
    # 厨房
    c.sb(43, fy + 1, -30, 'minecraft:smoker')
    c.sb(44, fy + 1, -30, 'minecraft:iron_block')
    c.sb(45, fy + 1, -30, 'minecraft:cauldron')
    c.fill(43, fy + 1, -28, 49, fy + 1, -28, Q)
    c.sb(44, fy + 2, -28, 'minecraft:smoker')
    c.sb(47, fy + 2, -28, 'minecraft:cauldron')
    for z in (-29, -27):
        c.fill(41, fy + 1, z, 41, fy + 2, z, 'minecraft:barrel')
    # VIP個室 (円卓風)
    c.table(58, -28, fy - 1)
    c.table(61, -28, fy - 1)
    c.fill(55, fy + 1, -30, 60, fy + 1, -30, 'minecraft:white_wool')
    # バーラウンジ
    c.fill(67, fy + 1, -30, 75, fy + 1, -30, Q)
    for x in (68, 70, 72, 74):
        c.fill(x, fy + 2, -30, x, fy + 2, -30, 'minecraft:iron_block')
    for z in (-28, -26):
        c.table(69, z, fy - 1)
        c.table(73, z, fy - 1)

    # 南帯: 待合ラウンジ (X41..53) / 個室ダイニング (X55..65) / バックヤード (X67..77)
    for dx in (47, 60, 72):
        c.fill(dx, fy + 1, 25, dx + 1, fy + 3, 25, AIR)
    c.fill(42, fy + 1, 29, 47, fy + 1, 29, 'minecraft:white_wool')
    c.table(50, 28, fy - 1)
    c.table(58, 28, fy - 1)
    c.table(60, 30, fy - 1)
    c.table(63, 28, fy - 1)
    c.fill(68, fy + 1, 30, 76, fy + 2, 30, 'minecraft:bookshelf')
    c.fill(68, fy + 1, 27, 70, fy + 1, 27, 'minecraft:barrel')

    # 中央区画: 展望レストラン (X46..77, Z-19..19)
    # 入口: 北 Z=-20 X58..61 / 南 Z=20 X58..61 / 西 X=45 Z0..1 / 東 X=78 Z0..1
    c.fill(58, fy + 1, -20, 61, fy + 3, -20, AIR)
    c.fill(58, fy + 1, 20, 61, fy + 3, 20, AIR)
    # バーカウンター (Z=12..13, X58..70) と厨房カウンター (Z=-12, X58..70)
    c.fill(58, fy + 1, 12, 70, fy + 1, 12, Q)
    c.fill(58, fy + 2, 12, 70, fy + 2, 12, 'minecraft:dark_oak_slab[type=bottom]')
    for x in (59, 62, 65, 68):
        c.sb(x, fy + 1, 13, 'minecraft:iron_block')
    c.fill(58, fy + 1, -12, 70, fy + 1, -12, Q)
    c.sb(60, fy + 2, -12, 'minecraft:smoker')
    c.sb(64, fy + 2, -12, 'minecraft:cauldron')
    c.sb(68, fy + 2, -12, 'minecraft:iron_block')
    # テーブル席 (西側・東側)
    for x in (49, 52, 74):
        for z in (-14, -8, -2, 4, 8, 16):
            c.table(x, z, fy - 1)
    # 照明 (天井 Y=158)
    for x, z in [(50, -14), (58, -14), (66, -14), (50, -2), (58, 0), (66, 0), (74, 0),
                 (50, 10), (62, 10), (72, 10), (58, 16), (70, 16), (50, 16)]:
        c.lamp(x, fy + 6, z)
    for x, z in [(45, -28), (48, -28), (57, -28), (60, -28), (70, -28), (74, -28),
                 (46, 28), (50, 28), (58, 28), (62, 28), (70, 28), (74, 28)]:
        c.lamp(x, fy + 6, z)

    c.save('build_b15f.mcfunction',
           ['# Step 4-2: B棟15F 展望レストラン＆バー (X40..88, Z-32..32, 床Y=152, 室内153..157, 天井158, 屋根159..160)',
            '# 中央: 展望レストラン / 北: 厨房・VIP個室・バーラウンジ / 南: 待合・個室ダイニング・バックヤード',
            '# 実行方法: /function corp_campus:build_b15f',
            '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X', ''],
           'tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-2 B棟15F 展望レストラン＆バー (Y152..160) を生成しました。","color":"green"}]')


if __name__ == '__main__':
    for floor_no, fy in FLOORS:
        hotel_floor(floor_no, fy)
    build_spa()
    build_top()
    ROOMS.sort(key=lambda r: r['id'])
    with open(os.path.join(HERE, 'hotel_rooms.json'), 'w', encoding='utf-8') as f:
        json.dump(ROOMS, f, ensure_ascii=False, indent=1)
    CORRIDOR_LAMPS.sort()
    with open(os.path.join(HERE, 'lamps_hotel.json'), 'w', encoding='utf-8') as f:
        json.dump(CORRIDOR_LAMPS, f)
    print('rooms', len(ROOMS), 'corridor lamps', len(CORRIDOR_LAMPS))
