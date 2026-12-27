# Step 4-1: B棟1F フル拡張 (北側 X40..88,Z-32..-1 / 東側 X65..88,Z0..24 / 南側 X40..88,Z25..32)
# 既存MVP (X:40..64, Z:0..24) の壁に開口のみ追加。床・内装は残す。
# 実行方法: /function corp_campus:build_b1f_ext （build_b1f の後に実行）
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X

fill 40 64 -32 88 64 -1 minecraft:oak_planks
fill 40 65 -32 88 69 -1 minecraft:air
fill 40 70 -32 88 70 -1 minecraft:smooth_quartz
fill 40 65 -32 40 69 -1 minecraft:smooth_quartz
fill 40 65 -32 88 69 -32 minecraft:smooth_quartz
fill 88 65 -32 88 69 -1 minecraft:smooth_quartz
fill 43 66 -32 46 68 -32 minecraft:tinted_glass
fill 50 66 -32 53 68 -32 minecraft:tinted_glass
fill 57 66 -32 60 68 -32 minecraft:tinted_glass
fill 65 66 -32 68 68 -32 minecraft:tinted_glass
fill 71 66 -32 74 68 -32 minecraft:tinted_glass
fill 84 67 -32 86 68 -32 minecraft:tinted_glass
fill 40 66 -30 40 68 -27 minecraft:tinted_glass
fill 40 66 -20 40 68 -17 minecraft:tinted_glass
fill 40 66 -12 40 68 -9 minecraft:tinted_glass
fill 88 66 -29 88 68 -25 minecraft:tinted_glass
fill 88 66 -16 88 68 -12 minecraft:tinted_glass
fill 88 66 -9 88 68 -6 minecraft:tinted_glass
fill 41 65 -5 78 69 -5 minecraft:light_gray_concrete
fill 84 65 -5 87 69 -5 minecraft:light_gray_concrete
fill 52 65 -31 52 69 -6 minecraft:light_gray_concrete
fill 64 65 -31 64 69 -6 minecraft:light_gray_concrete
fill 78 65 -31 78 69 -5 minecraft:light_gray_concrete
fill 83 65 -31 83 69 -5 minecraft:light_gray_concrete
fill 83 65 -21 88 69 -21 minecraft:light_gray_concrete
fill 45 65 -5 46 67 -5 minecraft:air
fill 57 65 -5 58 67 -5 minecraft:air
fill 70 65 -5 71 67 -5 minecraft:air
fill 83 65 -11 83 66 -10 minecraft:air
fill 43 65 0 44 67 0 minecraft:air
fill 57 65 0 58 67 0 minecraft:air
fill 65 64 0 88 64 24 minecraft:oak_planks
fill 65 65 0 88 69 24 minecraft:air
fill 65 70 0 88 70 24 minecraft:smooth_quartz
fill 88 65 0 88 69 24 minecraft:smooth_quartz
fill 65 65 24 88 69 24 minecraft:smooth_quartz
fill 69 65 0 88 69 0 minecraft:light_gray_concrete
fill 88 66 2 88 68 7 minecraft:tinted_glass
fill 88 66 14 88 68 19 minecraft:tinted_glass
fill 69 65 1 69 69 23 minecraft:light_gray_concrete
fill 69 65 5 69 67 6 minecraft:air
fill 69 65 17 69 67 18 minecraft:air
fill 70 65 11 87 69 11 minecraft:light_gray_concrete
fill 40 64 25 88 64 32 minecraft:oak_planks
fill 40 65 25 88 69 32 minecraft:air
fill 40 70 25 88 70 32 minecraft:smooth_quartz
fill 40 65 25 40 69 32 minecraft:smooth_quartz
fill 88 65 25 88 69 32 minecraft:smooth_quartz
fill 40 65 32 88 69 32 minecraft:smooth_quartz
fill 43 66 32 46 68 32 minecraft:tinted_glass
fill 51 66 32 54 68 32 minecraft:tinted_glass
fill 59 66 32 62 68 32 minecraft:tinted_glass
fill 67 66 32 70 68 32 minecraft:tinted_glass
fill 75 66 32 78 68 32 minecraft:tinted_glass
fill 82 66 32 85 68 32 minecraft:tinted_glass
fill 40 66 27 40 68 29 minecraft:tinted_glass
fill 88 66 27 88 68 29 minecraft:tinted_glass
fill 41 65 27 87 69 27 minecraft:light_gray_concrete
fill 65 65 24 68 67 24 minecraft:air
fill 47 65 27 48 67 27 minecraft:air
fill 62 65 27 63 67 27 minecraft:air
fill 78 65 27 79 67 27 minecraft:air
fill 55 65 28 55 69 31 minecraft:light_gray_concrete
fill 69 65 28 69 69 31 minecraft:light_gray_concrete
setblock 44 70 26 minecraft:sea_lantern
setblock 52 70 26 minecraft:sea_lantern
setblock 60 70 26 minecraft:sea_lantern
setblock 68 70 26 minecraft:sea_lantern
setblock 76 70 26 minecraft:sea_lantern
setblock 85 70 26 minecraft:sea_lantern
fill 84 70 -31 87 70 -22 minecraft:air
fill 84 64 -23 87 64 -22 minecraft:oak_planks
fill 84 65 -24 85 65 -24 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 84 66 -25 85 66 -25 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 84 67 -26 85 67 -26 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 84 68 -27 85 68 -27 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 84 69 -28 85 69 -28 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 84 70 -29 85 70 -29 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 83 65 -23 83 67 -22 minecraft:air
fill 42 65 31 53 66 31 minecraft:bookshelf
fill 42 65 30 46 65 30 minecraft:barrel
fill 49 65 29 52 65 29 minecraft:smooth_quartz
setblock 50 66 29 minecraft:lectern[facing=north]
fill 56 65 31 67 66 31 minecraft:bookshelf
fill 57 65 29 60 65 29 minecraft:barrel
fill 63 65 29 67 65 29 minecraft:barrel
fill 71 65 31 85 66 31 minecraft:bookshelf
fill 72 65 29 74 65 29 minecraft:smooth_quartz
setblock 73 66 29 minecraft:lectern[facing=north]
fill 80 65 29 84 65 29 minecraft:barrel
setblock 47 70 30 minecraft:sea_lantern
setblock 63 70 30 minecraft:sea_lantern
setblock 78 70 30 minecraft:sea_lantern
setblock 44 70 -3 minecraft:sea_lantern
setblock 50 70 -3 minecraft:sea_lantern
setblock 56 70 -3 minecraft:sea_lantern
setblock 62 70 -3 minecraft:sea_lantern
setblock 68 70 -3 minecraft:sea_lantern
setblock 74 70 -3 minecraft:sea_lantern
setblock 80 70 -3 minecraft:sea_lantern
setblock 86 70 -3 minecraft:sea_lantern
setblock 81 70 -29 minecraft:sea_lantern
setblock 81 70 -22 minecraft:sea_lantern
setblock 81 70 -15 minecraft:sea_lantern
setblock 81 70 -8 minecraft:sea_lantern
setblock 66 70 3 minecraft:sea_lantern
setblock 66 70 9 minecraft:sea_lantern
setblock 66 70 15 minecraft:sea_lantern
setblock 66 70 21 minecraft:sea_lantern
setblock 45 70 -25 minecraft:sea_lantern
setblock 49 70 -13 minecraft:sea_lantern
setblock 56 70 -25 minecraft:sea_lantern
setblock 60 70 -13 minecraft:sea_lantern
setblock 68 70 -25 minecraft:sea_lantern
setblock 73 70 -13 minecraft:sea_lantern
setblock 85 70 -16 minecraft:sea_lantern
setblock 85 70 -10 minecraft:sea_lantern
setblock 75 70 4 minecraft:sea_lantern
setblock 82 70 7 minecraft:sea_lantern
setblock 75 70 15 minecraft:sea_lantern
setblock 82 70 20 minecraft:sea_lantern
setblock 44 65 -30 minecraft:smoker
setblock 45 65 -30 minecraft:cauldron
setblock 46 65 -30 minecraft:iron_block
setblock 49 65 -30 minecraft:smoker
setblock 50 65 -30 minecraft:iron_block
fill 44 65 -18 49 65 -18 minecraft:smooth_quartz
setblock 45 66 -18 minecraft:smoker
setblock 47 66 -18 minecraft:cauldron
setblock 48 66 -18 minecraft:iron_block
fill 41 65 -28 41 66 -28 minecraft:barrel
fill 41 65 -26 41 66 -26 minecraft:barrel
fill 41 65 -24 41 66 -24 minecraft:barrel
setblock 54 65 -30 minecraft:smoker
setblock 55 65 -30 minecraft:iron_block
setblock 56 65 -30 minecraft:cauldron
setblock 60 65 -30 minecraft:smoker
setblock 61 65 -30 minecraft:iron_block
setblock 62 65 -30 minecraft:cauldron
fill 55 65 -17 62 65 -17 minecraft:smooth_quartz
setblock 56 66 -17 minecraft:smoker
setblock 58 66 -17 minecraft:blast_furnace
setblock 60 66 -17 minecraft:cauldron
fill 63 65 -28 63 66 -28 minecraft:barrel
fill 63 65 -26 63 66 -26 minecraft:barrel
fill 63 65 -24 63 66 -24 minecraft:barrel
fill 66 65 -7 75 65 -7 minecraft:smooth_quartz
setblock 67 66 -7 minecraft:cauldron
setblock 70 66 -7 minecraft:smoker
setblock 68 65 -24 minecraft:spruce_planks
setblock 68 66 -24 minecraft:brown_carpet
setblock 73 65 -24 minecraft:spruce_planks
setblock 73 66 -24 minecraft:brown_carpet
setblock 68 65 -17 minecraft:spruce_planks
setblock 68 66 -17 minecraft:brown_carpet
setblock 73 65 -17 minecraft:spruce_planks
setblock 73 66 -17 minecraft:brown_carpet
setblock 68 65 -10 minecraft:spruce_planks
setblock 68 66 -10 minecraft:brown_carpet
setblock 73 65 -10 minecraft:spruce_planks
setblock 73 66 -10 minecraft:brown_carpet
fill 65 65 -27 65 66 -27 minecraft:bookshelf
fill 65 65 -21 65 66 -21 minecraft:bookshelf
fill 65 65 -14 65 66 -14 minecraft:bookshelf
fill 87 65 -19 87 66 -19 minecraft:bookshelf
fill 87 65 -18 87 66 -18 minecraft:bookshelf
fill 87 65 -17 87 66 -17 minecraft:bookshelf
fill 87 65 -16 87 66 -16 minecraft:bookshelf
fill 87 65 -15 87 66 -15 minecraft:bookshelf
fill 84 65 -20 84 65 -17 minecraft:barrel
fill 71 65 2 77 66 2 minecraft:bookshelf
fill 81 65 2 87 66 2 minecraft:bookshelf
fill 72 65 8 77 66 8 minecraft:bookshelf
fill 81 65 8 86 66 8 minecraft:bookshelf
setblock 71 65 9 minecraft:quartz_stairs[facing=east,half=bottom,shape=straight]
setblock 72 65 9 minecraft:quartz_stairs[facing=east,half=bottom,shape=straight]
fill 72 65 13 72 66 22 minecraft:bookshelf
fill 76 65 13 76 66 22 minecraft:bookshelf
fill 80 65 13 80 66 22 minecraft:bookshelf
fill 84 65 13 84 66 22 minecraft:bookshelf
setblock 70 65 22 minecraft:lectern[facing=south]
fill 70 65 14 70 65 15 minecraft:dark_oak_slab[type=bottom]
tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-1 B棟1F 拡張 (北:厨房②③・カフェ・倉庫 / 東:売店・書店 / 階段室) を生成しました。","color":"green"}]


