# Step 0-2: 座標グリッド・マーカー設置用ファンクション
# 参照: docs/corporate_campus_master_spec.md 第2章 全体座標系・空間マスター規格
# 方角: 北 = -Z / 南 = +Z / 西 = -X / 東 = +X
# 実行方法: /function corp_campus:mark_campus

# === 0. 敷地外周（192×192: X:-96..+95, Z:-96..+95）の四隅 ===
setblock -96 64 -96 minecraft:black_concrete
setblock 95 64 -96 minecraft:black_concrete
setblock -96 64 95 minecraft:black_concrete
setblock 95 64 95 minecraft:black_concrete

# === 1. 原点・中央広場（サンクン: X:-24..+24, Z:-24..+24）===
setblock 0 64 0 minecraft:gold_block
setblock -24 64 -24 minecraft:emerald_block
setblock 24 64 -24 minecraft:emerald_block
setblock -24 64 24 minecraft:emerald_block
setblock 24 64 24 minecraft:emerald_block

# 十字軸（X=0 / Z=0 の主要アプローチ確認用）
fill -24 64 0 24 64 0 minecraft:light_gray_concrete replace minecraft:air
fill 0 64 -24 0 64 24 minecraft:light_gray_concrete replace minecraft:air

# === 2. A棟：本社タワー（北 / X:-32..+32, Z:-88..-40）===
# 色: white_concrete
setblock -32 64 -88 minecraft:white_concrete
setblock 32 64 -88 minecraft:white_concrete
setblock -32 64 -40 minecraft:white_concrete
setblock 32 64 -40 minecraft:white_concrete
# 南玄関軸（中央広場側）
fill -4 64 -40 4 64 -40 minecraft:white_concrete

# === 3. B棟：商業＆ホテル（東 / X:+40..+88, Z:-32..+32）===
# 色: orange_concrete
setblock 40 64 -32 minecraft:orange_concrete
setblock 88 64 -32 minecraft:orange_concrete
setblock 40 64 32 minecraft:orange_concrete
setblock 88 64 32 minecraft:orange_concrete
# 西玄関軸（中央広場側）
fill 40 64 -4 40 64 4 minecraft:orange_concrete

# === 4. C棟：R&D＆インフラ（西 / X:-88..-40, Z:-32..+32）===
# 色: light_blue_concrete
setblock -88 64 -32 minecraft:light_blue_concrete
setblock -40 64 -32 minecraft:light_blue_concrete
setblock -88 64 32 minecraft:light_blue_concrete
setblock -40 64 32 minecraft:light_blue_concrete
# 東玄関軸（中央広場側）
fill -40 64 -4 -40 64 4 minecraft:light_blue_concrete

# === 5. D棟：保安＆拘留（南 / X:-24..+24, Z:+40..+72）===
# 色: red_concrete
setblock -24 64 40 minecraft:red_concrete
setblock 24 64 40 minecraft:red_concrete
setblock -24 64 72 minecraft:red_concrete
setblock 24 64 72 minecraft:red_concrete
# 北玄関軸（中央広場側）
fill -4 64 40 4 64 40 minecraft:red_concrete

# === 6. MVP起点区画（無断変更禁止エリア）===
# B棟1F MVP (X:+40..+64, Z:0..+24, Y=64) -> yellow_concrete
setblock 40 64 0 minecraft:yellow_concrete
setblock 64 64 0 minecraft:yellow_concrete
setblock 40 64 24 minecraft:yellow_concrete
setblock 64 64 24 minecraft:yellow_concrete

# D棟 MVP (X:+8..+24, Z:+40..+56, Y=64 投影マーカー) -> pink_concrete
setblock 8 64 40 minecraft:pink_concrete
setblock 24 64 40 minecraft:pink_concrete
setblock 8 64 56 minecraft:pink_concrete
setblock 24 64 56 minecraft:pink_concrete

# メインEVシャフト (X:+43..+46, Z:+21..+24, Y=64) -> lime_concrete
fill 43 64 21 46 64 24 minecraft:lime_concrete

tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 0-2 キャンパス座標マーカーを設置しました。","color":"green"}]
tellraw @a [{"text":"  白=A棟 / 橙=B棟 / 水色=C棟 / 赤=D棟 / 緑=中央広場 / 黄=B棟MVP / 桃=D棟MVP / 黄緑=EVシャフト","color":"gray"}]
