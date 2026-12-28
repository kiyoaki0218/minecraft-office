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
    """SNBT のテキストコンポーネント (1.21.5+ は JSON 文字列ではなく素の SNBT)。"""
    t = text.replace(chr(92), chr(92) * 2).replace(chr(34), chr(92) + chr(34))
    s = '{text:"' + t + '"'
    if color:
        s += ',color:"' + color + '"'
    if bold:
        s += ',bold:true'
    return s + '}'


def text_width(text, bold=False):
    """看板の1行の描画幅（px）の概算。看板は 90px を超える行の後半を描画しないため、88px 以下に収める。"""
    narrow = set("iIl!.,:;'|")
    w = 0
    for ch in text:
        if ch == ' ':
            w += 4
        elif ch in narrow:
            w += 3
        elif ch in '[]()':
            w += 4
        elif ord(ch) < 128:
            w += 6
        else:
            w += 9
    if bold:
        w += len(text)
    return w


def check_line_width(lines, where):
    for i, line in enumerate(lines):
        # 太字は使わない（幅に余裕を持たせるため）
        w = text_width(line, bold=False)
        if w > 88:
            raise SystemExit(f'sign text too wide ({w}px, max 88): {where} line {i + 1}: {line}')


def sign_commands(x, y, z, facing, lines, colors=None, bold_first=False):
    """壁看板 (oak_wall_sign) を置き、4行のテキストを入れる。
    看板は facing の方向を向き、facing の逆側のブロックに取り付く。"""
    colors = colors or ['gold', 'yellow']
    out = [f'setblock {x} {y} {z} minecraft:oak_wall_sign[facing={facing}]']
    msgs = []
    for i in range(4):
        if i < len(lines) and lines[i]:
            msgs.append(jtext(lines[i], colors[i] if i < len(colors) else None, bold_first and i == 0))
        else:
            msgs.append('{text:""}')
    nbt = "{front_text:{messages:[" + ",".join(msgs) + "],color:\"black\",has_glowing_text:0b}}"
    out.append(f'data merge block {x} {y} {z} {nbt}')
    return out


# ============================================================ 看板一覧
# (x, y, z, facing, [1行目, 2行目, ...])
SIGNS = [
    # ---------------- B棟 1F (Y=68 に統一。3高の扉の上)
    (45, 68, -4, 'south', ['[1F] 厨房②', '権限: サービス以上']),
    (57, 68, -4, 'south', ['[1F] 厨房③', '権限: サービス以上']),
    (70, 68, -4, 'south', ['[1F] カフェ', '権限: なし']),
    (82, 68, -11, 'west', ['[1F] 倉庫', '権限: サービス以上']),
    (68, 68, 5, 'west', ['[1F] 売店・薬局', '権限: なし']),
    (68, 68, 17, 'west', ['[1F] 書店・雑貨', '権限: なし']),
    (47, 68, 26, 'north', ['[1F] 荷捌き場', '権限: サービス以上']),
    (62, 68, 26, 'north', ['[1F] 売店倉庫', '権限: サービス以上']),
    (78, 68, 26, 'north', ['[1F] 書店倉庫', '権限: サービス以上']),
    (82, 68, -23, 'west', ['[1F] 階段室', '権限: なし']),
    # ---------------- B棟 2F (Y=75)
    (47, 75, -4, 'south', ['[2F] 医務室', '権限: なし']),
    (61, 75, -4, 'south', ['[2F] 書店・雑貨', '権限: なし']),
    (72, 75, -4, 'south', ['[2F] カフェ 2階', '権限: なし']),
    (82, 75, -11, 'west', ['[2F] 清掃控室', '権限: サービス以上']),
    (68, 75, 5, 'west', ['[2F] ATM・両替所', '権限: なし']),
    (68, 75, 17, 'west', ['[2F] クリーニング', '権限: なし']),
    (47, 75, 26, 'north', ['[2F] 休憩室', '権限: 従業員以上']),
    (62, 75, 26, 'north', ['[2F] 印刷・コピー', '権限: 従業員以上']),
    (78, 75, 26, 'north', ['[2F] リネン倉庫', '権限: サービス以上']),
    # ---------------- B棟 3F (Y=83)
    (46, 83, -24, 'south', ['[3F] ランドリー', '権限: 従業員以上']),
    (59, 83, -24, 'south', ['[3F] リネン室', '権限: サービス以上']),
    (71, 83, -24, 'south', ['[3F] 備蓄・清掃庫', '権限: サービス以上']),
    (46, 83, 24, 'north', ['[3F] ラウンジ', '権限: 従業員以上']),
    (59, 83, 24, 'north', ['[3F] 自販機', '権限: なし']),
    (71, 83, 24, 'north', ['[3F] トイレ', '権限: なし']),
    (44, 83, 0, 'west', ['[3F] フィットネス', '権限: 従業員以上']),
    (79, 83, 0, 'east', ['[3F] ジム・更衣室', '権限: 従業員以上']),
    # ---------------- B棟 4F (Y=90)
    (46, 90, -24, 'south', ['[4F] シャワー室', '権限: 従業員以上']),
    (59, 90, -24, 'south', ['[4F] ランドリー', '権限: 従業員以上']),
    (71, 90, -24, 'south', ['[4F] リネン室', '権限: サービス以上']),
    (46, 90, 24, 'north', ['[4F] ラウンジ', '権限: 従業員以上']),
    (59, 90, 24, 'north', ['[4F] 共用キッチン', '権限: 従業員以上']),
    (71, 90, 24, 'north', ['[4F] 倉庫', '権限: サービス以上']),
    (44, 90, 0, 'west', ['[4F] レジデンス', '権限: 従業員以上']),
    (79, 90, 0, 'east', ['[4F] 社員個室', '権限: 従業員以上']),
    # ---------------- B棟 5F (Y=96)
    (63, 95, -11, 'south', ['[5F] フロント受付', '権限: 宿泊者以上']),
    (44, 96, 0, 'west', ['[5F] フロント', '権限: 宿泊者以上']),
    (79, 96, 0, 'east', ['[5F] 客室フロア', '権限: 宿泊者以上']),
    (82, 96, -23, 'west', ['[5F] 階段室', '権限: なし']),
    # ---------------- B棟 6F〜13F (客室フロア入口の案内)
    (82, 101, -29, 'west', ['[6F] 客室フロア', '権限: 宿泊者以上']),
    (82, 107, -24, 'west', ['[7F] 客室フロア', '権限: 宿泊者以上']),
    (82, 113, -29, 'west', ['[8F] 客室フロア', '権限: 宿泊者以上']),
    (82, 119, -24, 'west', ['[9F] 客室フロア', '権限: 宿泊者以上']),
    (82, 125, -29, 'west', ['[10F] 客室フロア', '権限: 宿泊者以上']),
    (82, 131, -24, 'west', ['[11F] 客室フロア', '権限: 宿泊者以上']),
    (82, 137, -29, 'west', ['[12F] 客室フロア', '権限: 宿泊者以上']),
    (82, 143, -24, 'west', ['[13F] 客室フロア', '権限: 宿泊者以上']),
    # ---------------- B棟 14F 温浴スパ (Y=150)
    (46, 150, -24, 'south', ['[14F] スパ受付', '権限: 宿泊者以上']),
    (58, 150, -24, 'south', ['[14F] 脱衣所A', '権限: 宿泊者以上']),
    (71, 150, -24, 'south', ['[14F] 脱衣所B', '権限: 宿泊者以上']),
    (47, 150, 24, 'north', ['[14F] 休憩ラウンジ', '権限: 宿泊者以上']),
    (60, 150, 24, 'north', ['[14F] シャワー室', '権限: 宿泊者以上']),
    (72, 150, 24, 'north', ['[14F] 展望ラウンジ', '権限: 宿泊者以上']),
    (44, 150, 0, 'west', ['[14F] 大浴場', '権限: 宿泊者以上']),
    (79, 150, 0, 'east', ['[14F] リラックス', '権限: 宿泊者以上']),
    # ---------------- B棟 15F 展望レストラン (Y=156)
    (46, 156, -24, 'south', ['[15F] 厨房', '権限: サービス以上']),
    (58, 156, -24, 'south', ['[15F] 貴賓個室', '権限: 宿泊者以上']),
    (71, 156, -24, 'south', ['[15F] バーラウンジ', '権限: なし']),
    (47, 156, 24, 'north', ['[15F] 待合ラウンジ', '権限: なし']),
    (60, 156, 24, 'north', ['[15F] ダイニング', '権限: 宿泊者以上']),
    (72, 156, 24, 'north', ['[15F] バックヤード', '権限: サービス以上']),
    (58, 156, -21, 'north', ['[15F] レストラン', '権限: なし']),
    (58, 156, 21, 'south', ['[15F] レストラン', '権限: なし']),
    (44, 156, 0, 'west', ['[15F] レストラン', '権限: なし']),
    (79, 156, 0, 'east', ['[15F] レストラン', '権限: なし']),
    # ---------------- D棟 1F (Y=68)
    (-2, 68, 44, 'north', ['[1F] 防災センター', '権限: なし']),
    (-13, 68, 68, 'south', ['[1F] 警備詰所', '権限: 警備以上']),
    (-2, 68, 68, 'south', ['[1F] 更衣室', '権限: 警備以上']),
    (8, 68, 68, 'south', ['[1F] 法務・監査', '権限: 役員以上']),
    (20, 68, 65, 'east', ['[1F] 階段室', '権限: なし']),
    (-21, 68, 66, 'north', ['[1F] 脱出サイロ', '権限: 警備以上']),
    # ---------------- D棟 2F (Y=75)
    (-11, 75, 44, 'north', ['[2F] 防災指令室', '権限: 警備以上']),
    (8, 75, 44, 'north', ['[2F] 会議室', '権限: 従業員以上']),
    (-11, 75, 68, 'south', ['[2F] 防災本部', '権限: 従業員以上']),
    (6, 75, 68, 'south', ['[2F] 内部監査室', '権限: 役員以上']),
    (20, 75, 57, 'east', ['[2F] 階段室', '権限: なし']),
    # ---------------- D棟 3F (Y=82)
    (-11, 82, 44, 'north', ['[3F] 防災備蓄倉庫', '権限: 警備以上']),
    (8, 82, 44, 'north', ['[3F] 研修・訓練室', '権限: 従業員以上']),
    (-11, 82, 68, 'south', ['[3F] 資機材庫', '権限: 警備以上']),
    (6, 82, 68, 'south', ['[3F] 機械室', '権限: サービス以上']),
    (20, 82, 65, 'east', ['[3F] 階段室', '権限: なし']),
    # ---------------- D棟 B1F (Y=59)
    (-19, 59, 60, 'north', ['[B1F] 留置管理室', '権限: 警備以上']),
    (-10, 59, 60, 'north', ['[B1F] 証拠品検査室', '権限: 警備以上']),
    (-2, 59, 60, 'north', ['[B1F] 職員休憩室', '権限: 警備以上']),
    (6, 59, 60, 'north', ['[B1F] 会議室', '権限: 警備以上']),
    (13, 59, 60, 'north', ['[B1F] 通信設備室', '権限: 警備以上']),
    (20, 59, 60, 'north', ['[B1F] 防災備蓄庫A', '権限: 警備以上']),
    (7, 59, 47, 'west', ['[B1F] 司令室', '権限: 警備以上']),
    # ---------------- D棟 B2F (Y=51)
    (-19, 51, 44, 'north', ['[B2F] 集団房G1', '権限: 警備のみ']),
    (-11, 51, 44, 'north', ['[B2F] 独房B', '権限: 警備のみ']),
    (-5, 51, 44, 'north', ['[B2F] 独房C', '権限: 警備のみ']),
    (1, 51, 44, 'north', ['[B2F] 独房D', '権限: 警備のみ']),
    (-21, 51, 60, 'north', ['[B2F] 保安前室', '権限: 警備のみ']),
    (-13, 51, 60, 'north', ['[B2F] 証拠保管庫', '権限: 警備のみ']),
    (-4, 51, 60, 'north', ['[B2F] 独房E', '権限: 警備のみ']),
    (3, 51, 60, 'north', ['[B2F] 機械室', '権限: 警備以上']),
    (11, 51, 60, 'north', ['[B2F] 予備房', '権限: 警備以上']),
    (20, 51, 60, 'north', ['[B2F] 予備倉庫', '権限: 警備以上']),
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
             '# 看板は oak_wall_sign。front_text に4行のテキストを data merge で設定する（1.21.5+ は素の SNBT コンポーネント）。',
             '# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X', '']
    for x, y, z, facing, text_lines in SIGNS:
        check_line_width(text_lines, f'({x},{y},{z})')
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
        # メニュー看板 (1行 90px 以内)
        mx, my, mz, mf = menu
        menu_lines = [f'[{floor_label}] 客室メニュー', '内線 ' + str(rid), '朝食 7:00-10:00', '権限: ホテル宿泊者']
        check_line_width(menu_lines, f'room {rid} menu')
        lines += sign_commands(mx, my, mz, mf, menu_lines)
    lines.append('tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-8 ホテル代表客室5室の家具 (TV・端末・メニュー看板) を設置しました。","color":"green"}]')
    save('build_room_furniture.mcfunction', lines)

    # 参考データ
    with open(os.path.join(HERE, 'signs.json'), 'w', encoding='utf-8') as f:
        json.dump({'signs': [{'x': x, 'y': y, 'z': z, 'facing': fa, 'lines': t} for x, y, z, fa, t in SIGNS],
                   'representative_rooms': [r[0] for r in ROOMS]}, f, ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main()
