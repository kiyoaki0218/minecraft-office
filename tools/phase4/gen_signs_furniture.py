#!/usr/bin/env python3
# Step 4-8: 確定仕様の看板テキスト一括設置 (build_signs.mcfunction) と
# ホテル代表客室の簡易家具 (TV・社内端末・メニュー看板: build_room_furniture.mcfunction) を生成する。
# 看板フォーマット: [フロア] ゾーン名 / 権限: ○○以上
# 家具規格: テレビ=black_concrete + smooth_quartz 枠 / 社内端末=lectern / メニュー看板=oak_wall_sign
import json
import os

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, '..', '..', 'datapack', 'corp_campus', 'data', 'corp_campus', 'function')


def save(name, lines):
    with open(os.path.join(OUT, name), 'w', encoding='utf-8', newline='\n') as f:
        f.write('\n'.join(lines) + '\n')
    print(name, len([l for l in lines if l and not l.startswith('#')]), 'commands')


def jtext(text, color=None, bold=False):
    s = '{"text":"' + text + '"'
    if color:
        s += ',"color":"' + color + '"'
    if bold:
        s += ',"bold":true'
    return s + '}'


def sign_commands(x, y, z, facing, lines, colors=None, bold_first=True):
    """壁看板 (oak_wall_sign) を置き、4行のテキストを入れる。
    看板は facing の方向を向き、facing の逆側のブロックに取り付く。"""
    colors = colors or ['gold', 'yellow']
    out = [f'setblock {x} {y} {z} minecraft:oak_wall_sign[facing={facing}]']
    msgs = []
    for i in range(4):
        if i < len(lines) and lines[i]:
            msgs.append(jtext(lines[i], colors[i] if i < len(colors) else None, bold_first and i == 0))
        else:
            msgs.append('{"text":""}')
    nbt = "{front_text:{messages:['" + "','".join(msgs) + "'],color:\"black\",has_glowing_text:0b}}"
    out.append(f'data merge block {x} {y} {z} {nbt}')
    return out


# ============================================================ 看板一覧
# (x, y, z, facing, [1行目, 2行目, ...])
SIGNS = [
    # ---------------- B棟 1F (Y=68 に統一。3高の扉の上)
    (45, 68, -4, 'south', ['[1F] 厨房②', '権限: SERVICE以上']),
    (57, 68, -4, 'south', ['[1F] 厨房③', '権限: SERVICE以上']),
    (70, 68, -4, 'south', ['[1F] カフェ＆ベーカリー', '権限: なし']),
    (82, 68, -11, 'west', ['[1F] 倉庫', '権限: SERVICE以上']),
    (68, 68, 5, 'west', ['[1F] 売店・ドラッグストア', '権限: なし']),
    (68, 68, 17, 'west', ['[1F] 書店・雑貨', '権限: なし']),
    (47, 68, 26, 'north', ['[1F] 配送・荷捌きセンター', '権限: SERVICE以上']),
    (62, 68, 26, 'north', ['[1F] 売店バックヤード', '権限: SERVICE以上']),
    (78, 68, 26, 'north', ['[1F] 書店倉庫・事務所', '権限: SERVICE以上']),
    (82, 68, -23, 'west', ['[1F] 階段室 STAIRWELL', '権限: なし']),
    # ---------------- B棟 2F (Y=75)
    (47, 75, -4, 'south', ['[2F] 医務室', '権限: なし']),
    (61, 75, -4, 'south', ['[2F] 書店・雑貨 2F', '権限: なし']),
    (72, 75, -4, 'south', ['[2F] カフェ 2F', '権限: なし']),
    (82, 75, -11, 'west', ['[2F] 倉庫・清掃控室', '権限: SERVICE以上']),
    (68, 75, 5, 'west', ['[2F] ATM＆両替所', '権限: なし']),
    (68, 75, 17, 'west', ['[2F] クリーニング受付', '権限: なし']),
    (47, 75, 26, 'north', ['[2F] 従業員休憩室', '権限: EMPLOYEE以上']),
    (62, 75, 26, 'north', ['[2F] 印刷・コピー室', '権限: EMPLOYEE以上']),
    (78, 75, 26, 'north', ['[2F] クリーニング倉庫', '権限: SERVICE以上']),
    # ---------------- B棟 3F (Y=83)
    (46, 83, -24, 'south', ['[3F] ランドリー', '権限: EMPLOYEE以上']),
    (59, 83, -24, 'south', ['[3F] リネン室', '権限: SERVICE以上']),
    (71, 83, -24, 'south', ['[3F] 備蓄・清掃庫', '権限: SERVICE以上']),
    (46, 83, 24, 'north', ['[3F] ラウンジ', '権限: EMPLOYEE以上']),
    (59, 83, 24, 'north', ['[3F] 自販機コーナー', '権限: なし']),
    (71, 83, 24, 'north', ['[3F] トイレ', '権限: なし']),
    (44, 83, 0, 'west', ['[3F] フィットネスジム', '権限: EMPLOYEE以上']),
    (79, 83, 0, 'east', ['[3F] ジム・更衣室', '権限: EMPLOYEE以上']),
    # ---------------- B棟 4F (Y=90)
    (46, 90, -24, 'south', ['[4F] シャワー室', '権限: EMPLOYEE以上']),
    (59, 90, -24, 'south', ['[4F] ランドリー', '権限: EMPLOYEE以上']),
    (71, 90, -24, 'south', ['[4F] リネン室', '権限: SERVICE以上']),
    (46, 90, 24, 'north', ['[4F] ラウンジ', '権限: EMPLOYEE以上']),
    (59, 90, 24, 'north', ['[4F] 共用キッチン', '権限: EMPLOYEE以上']),
    (71, 90, 24, 'north', ['[4F] 倉庫', '権限: SERVICE以上']),
    (44, 90, 0, 'west', ['[4F] 社員レジデンス', '権限: EMPLOYEE以上']),
    (79, 90, 0, 'east', ['[4F] 社員個室', '権限: EMPLOYEE以上']),
    # ---------------- B棟 5F (Y=96)
    (63, 95, -11, 'south', ['[5F] HOTEL FRONT', '権限: GUEST KEY CHECK-IN']),
    (44, 96, 0, 'west', ['[5F] HOTEL FRONT', '権限: HOTEL GUEST以上']),
    (79, 96, 0, 'east', ['[5F] 客室 501-506', '権限: HOTEL GUEST以上']),
    (82, 96, -23, 'west', ['[5F] 階段室 STAIRWELL', '権限: なし']),
    # ---------------- B棟 6F〜13F (客室フロア入口の案内)
    (82, 101, -29, 'west', ['[6F] HOTEL GUEST ROOMS', '権限: HOTEL GUEST以上']),
    (82, 107, -24, 'west', ['[7F] HOTEL GUEST ROOMS', '権限: HOTEL GUEST以上']),
    (82, 113, -29, 'west', ['[8F] HOTEL GUEST ROOMS', '権限: HOTEL GUEST以上']),
    (82, 119, -24, 'west', ['[9F] HOTEL GUEST ROOMS', '権限: HOTEL GUEST以上']),
    (82, 125, -29, 'west', ['[10F] HOTEL GUEST ROOMS', '権限: HOTEL GUEST以上']),
    (82, 131, -24, 'west', ['[11F] HOTEL GUEST ROOMS', '権限: HOTEL GUEST以上']),
    (82, 137, -29, 'west', ['[12F] HOTEL GUEST ROOMS', '権限: HOTEL GUEST以上']),
    (82, 143, -24, 'west', ['[13F] HOTEL GUEST ROOMS', '権限: HOTEL GUEST以上']),
    # ---------------- B棟 14F 温浴スパ (Y=150)
    (46, 150, -24, 'south', ['[14F] スパ受付', '権限: HOTEL GUEST以上']),
    (58, 150, -24, 'south', ['[14F] 脱衣所A', '権限: HOTEL GUEST以上']),
    (71, 150, -24, 'south', ['[14F] 脱衣所B', '権限: HOTEL GUEST以上']),
    (47, 150, 24, 'north', ['[14F] 休憩ラウンジ', '権限: HOTEL GUEST以上']),
    (60, 150, 24, 'north', ['[14F] 水風呂・シャワー', '権限: HOTEL GUEST以上']),
    (72, 150, 24, 'north', ['[14F] 展望ラウンジ', '権限: HOTEL GUEST以上']),
    (44, 150, 0, 'west', ['[14F] 大浴場・サウナ', '権限: HOTEL GUEST以上']),
    (79, 150, 0, 'east', ['[14F] リラクゼーション', '権限: HOTEL GUEST以上']),
    # ---------------- B棟 15F 展望レストラン (Y=156)
    (46, 156, -24, 'south', ['[15F] レストラン厨房', '権限: SERVICE以上']),
    (58, 156, -24, 'south', ['[15F] VIP個室', '権限: HOTEL GUEST以上']),
    (71, 156, -24, 'south', ['[15F] バーラウンジ', '権限: なし']),
    (47, 156, 24, 'north', ['[15F] 待合ラウンジ', '権限: なし']),
    (60, 156, 24, 'north', ['[15F] 個室ダイニング', '権限: HOTEL GUEST以上']),
    (72, 156, 24, 'north', ['[15F] バックヤード', '権限: SERVICE以上']),
    (58, 156, -21, 'north', ['[15F] 展望レストラン', '権限: なし']),
    (58, 156, 21, 'south', ['[15F] 展望レストラン', '権限: なし']),
    (44, 156, 0, 'west', ['[15F] 展望レストラン', '権限: なし']),
    (79, 156, 0, 'east', ['[15F] 展望レストラン', '権限: なし']),
    # ---------------- D棟 1F (Y=68)
    (-2, 68, 44, 'north', ['[1F] 総合防災センター受付', '権限: なし']),
    (-13, 68, 68, 'south', ['[1F] 警備詰所', '権限: SECURITY以上']),
    (-2, 68, 68, 'south', ['[1F] 更衣室', '権限: SECURITY以上']),
    (8, 68, 68, 'south', ['[1F] 法務・内部監査分室', '権限: EXECUTIVE以上']),
    (20, 68, 65, 'east', ['[1F] 階段室 STAIRWELL', '権限: なし']),
    (-21, 68, 66, 'north', ['[1F] 脱出サイロ', '権限: SECURITY以上']),
    # ---------------- D棟 2F (Y=75)
    (-11, 75, 44, 'north', ['[2F] 防災指令室', '権限: SECURITY以上']),
    (8, 75, 44, 'north', ['[2F] 会議室', '権限: EMPLOYEE以上']),
    (-11, 75, 68, 'south', ['[2F] 防災本部事務室', '権限: EMPLOYEE以上']),
    (6, 75, 68, 'south', ['[2F] 内部監査室', '権限: EXECUTIVE以上']),
    (20, 75, 57, 'east', ['[2F] 階段室 STAIRWELL', '権限: なし']),
    # ---------------- D棟 3F (Y=82)
    (-11, 82, 44, 'north', ['[3F] 防災備蓄倉庫', '権限: SECURITY以上']),
    (8, 82, 44, 'north', ['[3F] 研修・訓練室', '権限: EMPLOYEE以上']),
    (-11, 82, 68, 'south', ['[3F] 資機材庫', '権限: SECURITY以上']),
    (6, 82, 68, 'south', ['[3F] 機械室', '権限: SERVICE以上']),
    (20, 82, 65, 'east', ['[3F] 階段室 STAIRWELL', '権限: なし']),
    # ---------------- D棟 B1F (Y=59)
    (-19, 59, 60, 'north', ['[B1F] 留置管理室', '権限: SECURITY以上']),
    (-10, 59, 60, 'north', ['[B1F] 証拠品検査室', '権限: SECURITY以上']),
    (-2, 59, 60, 'north', ['[B1F] 職員休憩室', '権限: SECURITY以上']),
    (6, 59, 60, 'north', ['[B1F] 会議室', '権限: SECURITY以上']),
    (13, 59, 60, 'north', ['[B1F] 通信設備室', '権限: SECURITY以上']),
    (20, 59, 60, 'north', ['[B1F] 防災備蓄庫A', '権限: SECURITY以上']),
    (7, 59, 47, 'west', ['[B1F] セキュリティ司令室', '権限: SECURITY以上']),
    # ---------------- D棟 B2F (Y=51)
    (-19, 51, 44, 'north', ['[B2F] 集団房G1', '権限: SECURITY ONLY']),
    (-11, 51, 44, 'north', ['[B2F] 独房B CELL BLOCK', '権限: SECURITY ONLY']),
    (-5, 51, 44, 'north', ['[B2F] 独房C CELL BLOCK', '権限: SECURITY ONLY']),
    (1, 51, 44, 'north', ['[B2F] 独房D CELL BLOCK', '権限: SECURITY ONLY']),
    (-21, 51, 60, 'north', ['[B2F] 保安前室', '権限: SECURITY ONLY']),
    (-13, 51, 60, 'north', ['[B2F] 証拠保管庫 EV-01', '権限: SECURITY ONLY']),
    (-4, 51, 60, 'north', ['[B2F] 独房E CELL BLOCK', '権限: SECURITY ONLY']),
    (3, 51, 60, 'north', ['[B2F] 機械室', '権限: SECURITY以上']),
    (11, 51, 60, 'north', ['[B2F] 予備房', '権限: SECURITY以上']),
    (20, 51, 60, 'north', ['[B2F] 予備倉庫', '権限: SECURITY以上']),
]


# ============================================================ ホテル代表客室の家具
# TV は (中心x, z, 床Y, 向き) で、南北の壁に沿って 3幅×3高 (quartz 枠 + black_concrete 画面)。
ROOMS = [
    # id, floor, fy, tv(center_x, z, axis), terminal lectern (x, y, z, facing), menu sign (x, y, z, facing)
    (501, '5F', 92, (47, -31, 'z'), (49, 93, -31, 'south'), (52, 95, -29, 'west')),
    (601, '6F', 98, (59, -31, 'z'), (61, 99, -31, 'south'), (63, 101, -29, 'west')),
    (610, '6F', 98, (47, -31, 'z'), (49, 99, -31, 'south'), (52, 101, -29, 'west')),
    (611, '6F', 98, (47, 31, 'z'), (50, 99, 31, 'north'), (53, 101, 29, 'west')),
    (612, '6F', 98, (50, -19, 'z'), (52, 99, -19, 'south'), (55, 101, -10, 'west')),
]


def main():
    # ---- build_signs.mcfunction
    lines = ['# Step 4-8: 主要ゾーンの看板 (確定フォーマット: [フロア] ゾーン名 / 権限: ○○以上)',
             '# 実行方法: /function corp_campus:build_signs',
             '# 看板は oak_wall_sign。front_text に4行のテキストを data merge で設定する。',
             '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X', '']
    for x, y, z, facing, text_lines in SIGNS:
        lines += sign_commands(x, y, z, facing, text_lines)
    lines.append('tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-8 主要ゾーンの看板 %d 枚を設置しました。","color":"green"}]' % len(SIGNS))
    save('build_signs.mcfunction', lines)

    # ---- build_room_furniture.mcfunction
    lines = ['# Step 4-8: ホテル代表客室の標準家具 (TV・社内端末・メニュー看板)',
             '# 対象: 501 / 601 / 610 (北西スイート) / 611 (南西スイート) / 612 (中央西スイート)',
             '# TV: black_concrete 画面 + smooth_quartz 枠 (3幅×3高) / 端末: lectern / メニュー: oak_wall_sign',
             '# 実行方法: /function corp_campus:build_room_furniture', '']
    for rid, floor_label, fy, tv, term, menu in ROOMS:
        tx, tz, axis = tv
        y1, y2, y3 = fy + 1, fy + 2, fy + 3
        lines.append(f'# --- 客室 {rid} ({floor_label}) ---')
        # TV (Z面): x=tx-1..tx+1, y=y1..y3, z=tz
        lines.append(f'fill {tx-1} {y1} {tz} {tx+1} {y1} {tz} minecraft:smooth_quartz')
        lines.append(f'fill {tx-1} {y2} {tz} {tx+1} {y2} {tz} minecraft:black_concrete')
        lines.append(f'fill {tx-1} {y3} {tz} {tx+1} {y3} {tz} minecraft:smooth_quartz')
        # 社内端末 (lectern)
        ex, ey, ez, ef = term
        lines.append(f'setblock {ex} {ey} {ez} minecraft:lectern[facing={ef}]')
        # メニュー看板
        mx, my, mz, mf = menu
        lines += sign_commands(mx, my, mz, mf, [f'[{floor_label}] ROOM SERVICE', 'ご宿泊ありがとうございます', '朝食 7:00-10:00 / 内線 ' + str(rid), '権限: HOTEL GUEST'])
    lines.append('tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-8 ホテル代表客室5室の家具 (TV・端末・メニュー看板) を設置しました。","color":"green"}]')
    save('build_room_furniture.mcfunction', lines)

    # 参考データ
    with open(os.path.join(HERE, 'signs.json'), 'w', encoding='utf-8') as f:
        json.dump({'signs': [{'x': x, 'y': y, 'z': z, 'facing': fa, 'lines': t} for x, y, z, fa, t in SIGNS],
                   'representative_rooms': [r[0] for r in ROOMS]}, f, ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main()
