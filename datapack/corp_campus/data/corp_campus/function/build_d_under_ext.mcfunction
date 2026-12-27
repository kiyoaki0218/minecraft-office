# Step 4-3: D棟 B1F/B2F 拡張 (X-24..24, Z40..72) + 既存MVP接続 + 1F梯子延長 + 脱出サイロ
# B1F (Y=56): 保安ホール / 留置管理室 / 証拠品検査室 / 職員休憩室 / 会議室 / 通信設備室 / 防災備蓄庫A
# B2F (Y=48): 集団房 / 独房B〜E / 証拠保管庫 / 保安前室 / 機械室 / 予備房 / 予備倉庫 / 脱出サイロ
# 実行順: build_d_base → build_d_above → build_d_under_ext
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X

fill -24 56 40 7 56 72 minecraft:polished_diorite
fill -24 57 40 7 61 72 minecraft:air
fill -24 62 40 7 62 72 minecraft:polished_deepslate
fill 8 56 57 24 56 72 minecraft:polished_diorite
fill 8 57 57 24 61 72 minecraft:air
fill 8 62 57 24 62 72 minecraft:polished_deepslate
fill -24 63 40 7 63 72 minecraft:stone
fill 8 63 57 24 63 72 minecraft:stone
fill -24 56 40 -24 62 72 minecraft:polished_deepslate
fill -24 56 40 7 62 40 minecraft:polished_deepslate
fill 24 56 57 24 62 72 minecraft:polished_deepslate
fill -24 56 72 24 62 72 minecraft:polished_deepslate
fill 8 57 47 8 58 48 minecraft:air
fill -23 57 61 23 61 61 minecraft:polished_deepslate
fill -19 57 61 -19 58 61 minecraft:air
fill -10 57 61 -10 58 61 minecraft:air
fill -2 57 61 -2 58 61 minecraft:air
fill 6 57 61 6 58 61 minecraft:air
fill 13 57 61 13 58 61 minecraft:air
fill 20 57 61 20 58 61 minecraft:air
fill -15 57 62 -15 61 71 minecraft:polished_deepslate
fill -6 57 62 -6 61 71 minecraft:polished_deepslate
fill 2 57 62 2 61 71 minecraft:polished_deepslate
fill 10 57 62 10 61 71 minecraft:polished_deepslate
fill 17 57 62 17 61 71 minecraft:polished_deepslate
setblock -18 62 42 minecraft:sea_lantern
setblock -8 62 42 minecraft:sea_lantern
setblock 2 62 42 minecraft:sea_lantern
setblock -18 62 50 minecraft:sea_lantern
setblock -8 62 50 minecraft:sea_lantern
setblock 2 62 50 minecraft:sea_lantern
setblock 8 62 50 minecraft:sea_lantern
setblock -18 62 58 minecraft:sea_lantern
setblock -8 62 58 minecraft:sea_lantern
setblock 2 62 58 minecraft:sea_lantern
setblock 8 62 58 minecraft:sea_lantern
setblock 16 62 58 minecraft:sea_lantern
setblock 20 62 58 minecraft:sea_lantern
setblock -19 62 64 minecraft:sea_lantern
setblock -10 62 66 minecraft:sea_lantern
setblock -2 62 66 minecraft:sea_lantern
setblock 6 62 66 minecraft:sea_lantern
setblock 13 62 66 minecraft:sea_lantern
setblock 20 62 66 minecraft:sea_lantern
fill -22 57 44 -16 57 44 minecraft:smooth_quartz
setblock -19 58 44 minecraft:lectern[facing=south]
fill -23 57 41 -23 58 43 minecraft:iron_block
fill -8 57 55 -2 58 55 minecraft:bookshelf
fill 6 57 63 8 58 65 minecraft:iron_block
fill 13 57 63 15 58 65 minecraft:iron_block
fill 18 57 63 22 58 71 minecraft:bookshelf
fill -24 48 40 7 48 72 minecraft:polished_diorite
fill -24 49 40 7 53 72 minecraft:air
fill -24 54 40 7 54 72 minecraft:polished_deepslate
fill 8 48 57 24 48 72 minecraft:polished_diorite
fill 8 49 57 24 53 72 minecraft:air
fill 8 54 57 24 54 72 minecraft:polished_deepslate
fill -24 55 40 7 55 72 minecraft:stone
fill 8 55 57 24 55 72 minecraft:stone
fill -24 48 40 -24 54 72 minecraft:polished_deepslate
fill -24 48 40 7 54 40 minecraft:polished_deepslate
fill 24 48 57 24 54 72 minecraft:polished_deepslate
fill -24 48 72 24 54 72 minecraft:polished_deepslate
fill 8 49 41 8 50 42 minecraft:air
fill -23 49 45 3 53 45 minecraft:polished_deepslate
fill -19 49 45 -19 50 45 minecraft:air
setblock -19 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
setblock -19 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
fill -11 49 45 -11 50 45 minecraft:air
setblock -11 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
setblock -11 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
fill -5 49 45 -5 50 45 minecraft:air
setblock -5 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
setblock -5 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
fill 1 49 45 1 50 45 minecraft:air
setblock 1 49 45 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
setblock 1 50 45 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
fill -14 49 46 -14 53 56 minecraft:polished_deepslate
fill -8 49 46 -8 53 56 minecraft:polished_deepslate
fill -2 49 46 -2 53 56 minecraft:polished_deepslate
fill 3 49 46 3 53 56 minecraft:polished_deepslate
fill -23 49 61 23 53 61 minecraft:polished_deepslate
fill -21 49 61 -20 50 61 minecraft:air
fill 3 49 61 3 50 61 minecraft:air
fill 20 49 61 20 50 61 minecraft:air
fill -13 49 61 -13 50 61 minecraft:air
setblock -13 49 61 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
setblock -13 50 61 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
fill -4 49 61 -4 50 61 minecraft:air
setblock -4 49 61 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
setblock -4 50 61 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
fill 11 49 61 11 50 61 minecraft:air
setblock 11 49 61 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false]
setblock 11 50 61 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false]
fill -17 49 62 -17 53 71 minecraft:polished_deepslate
fill -8 49 62 -8 53 71 minecraft:polished_deepslate
fill 0 49 62 0 53 71 minecraft:polished_deepslate
fill 7 49 62 7 53 71 minecraft:polished_deepslate
fill 16 49 62 16 53 71 minecraft:polished_deepslate
setblock -18 54 42 minecraft:sea_lantern
setblock -8 54 42 minecraft:sea_lantern
setblock 2 54 42 minecraft:sea_lantern
setblock -18 54 58 minecraft:sea_lantern
setblock -8 54 58 minecraft:sea_lantern
setblock 2 54 58 minecraft:sea_lantern
setblock 12 54 58 minecraft:sea_lantern
setblock 20 54 58 minecraft:sea_lantern
setblock 5 54 48 minecraft:sea_lantern
setblock 5 54 54 minecraft:sea_lantern
setblock -19 54 52 minecraft:sea_lantern
setblock -11 54 51 minecraft:sea_lantern
setblock -5 54 51 minecraft:sea_lantern
setblock 1 54 51 minecraft:sea_lantern
setblock -13 54 65 minecraft:sea_lantern
setblock -11 54 69 minecraft:sea_lantern
setblock -4 54 65 minecraft:sea_lantern
setblock 3 54 65 minecraft:sea_lantern
setblock 11 54 65 minecraft:sea_lantern
setblock 20 54 65 minecraft:sea_lantern
setblock -21 54 64 minecraft:sea_lantern
setblock -22 49 49 minecraft:white_bed[facing=east,part=foot]
setblock -21 49 49 minecraft:white_bed[facing=east,part=head]
setblock -19 49 49 minecraft:white_bed[facing=east,part=foot]
setblock -18 49 49 minecraft:white_bed[facing=east,part=head]
setblock -22 49 51 minecraft:white_bed[facing=east,part=foot]
setblock -21 49 51 minecraft:white_bed[facing=east,part=head]
setblock -19 49 51 minecraft:white_bed[facing=east,part=foot]
setblock -18 49 51 minecraft:white_bed[facing=east,part=head]
setblock -22 49 53 minecraft:white_bed[facing=east,part=foot]
setblock -21 49 53 minecraft:white_bed[facing=east,part=head]
setblock -19 49 53 minecraft:white_bed[facing=east,part=foot]
setblock -18 49 53 minecraft:white_bed[facing=east,part=head]
fill -12 49 55 -12 49 55 minecraft:white_bed[facing=south,part=foot]
fill -12 49 56 -12 49 56 minecraft:white_bed[facing=south,part=head]
fill -6 49 55 -6 49 55 minecraft:white_bed[facing=south,part=foot]
fill -6 49 56 -6 49 56 minecraft:white_bed[facing=south,part=head]
fill 0 49 55 0 49 55 minecraft:white_bed[facing=south,part=foot]
fill 0 49 56 0 49 56 minecraft:white_bed[facing=south,part=head]
fill -5 49 70 -5 49 70 minecraft:white_bed[facing=south,part=foot]
fill -5 49 71 -5 49 71 minecraft:white_bed[facing=south,part=head]
fill -15 49 64 -15 50 71 minecraft:bookshelf
fill -12 49 64 -12 50 71 minecraft:bookshelf
fill -9 49 64 -9 50 71 minecraft:bookshelf
fill -16 49 62 -14 49 62 minecraft:barrel
fill 8 49 63 8 50 70 minecraft:bookshelf
fill 17 49 63 17 50 70 minecraft:bookshelf
fill 1 49 70 6 49 70 minecraft:iron_block
fill 8 49 70 15 49 70 minecraft:barrel
fill -23 49 68 -19 69 71 minecraft:air
fill -18 49 67 -18 69 72 minecraft:polished_deepslate
fill -23 49 67 -18 69 67 minecraft:polished_deepslate
fill -21 49 67 -20 50 67 minecraft:air
fill -21 57 67 -20 58 67 minecraft:air
fill -21 65 67 -20 66 67 minecraft:air
setblock -21 49 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 50 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 51 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 52 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 53 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 54 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 55 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 56 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 57 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 58 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 59 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 60 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 61 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 62 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 63 68 minecraft:ladder[facing=south,waterlogged=false]
setblock -21 64 68 minecraft:ladder[facing=south,waterlogged=false]
fill 11 62 42 11 64 42 minecraft:air
setblock 11 62 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 63 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 64 42 minecraft:ladder[facing=east,waterlogged=false]
fill 10 65 41 12 69 43 minecraft:polished_deepslate
fill 11 65 42 11 69 42 minecraft:air
fill 12 65 42 12 66 42 minecraft:air

tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-3 D棟 地下B1F/B2F拡張 (独房・集団房・証拠庫・脱出サイロ) を生成しました。","color":"green"}]
