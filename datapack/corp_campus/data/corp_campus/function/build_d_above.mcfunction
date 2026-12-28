# Step 4-3: D棟 地上1F〜3F (X-24..24, Z40..72, 1F=Y64 / 2F=Y71 / 3F=Y78, 屋根Y84)
# 1F: 受付ロビー・総合防災センター / 警備詰所 / 更衣室 / 法務・内部監査分室
# 2F: 防災指令室 / 会議室 / 防災本部事務室 / 内部監査室
# 3F: 防災備蓄倉庫 / 研修・訓練室 / 資機材庫 / 機械室 / 階段室 (X15..18, Z57..66)
# 実行順: build_d_base → build_d_above → build_d_under_ext
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X

fill -24 64 40 24 64 72 minecraft:polished_andesite
fill -24 65 40 24 69 72 minecraft:air
fill -24 70 40 24 70 72 minecraft:smooth_quartz
fill -24 65 40 -24 69 72 minecraft:light_gray_concrete
fill 24 65 40 24 69 72 minecraft:light_gray_concrete
fill -24 65 40 24 69 40 minecraft:light_gray_concrete
fill -24 65 72 24 69 72 minecraft:light_gray_concrete
fill -21 66 40 -18 68 40 minecraft:tinted_glass
fill -13 66 40 -10 68 40 minecraft:tinted_glass
fill -8 66 40 -5 68 40 minecraft:tinted_glass
fill 5 66 40 8 68 40 minecraft:tinted_glass
fill 12 66 40 15 68 40 minecraft:tinted_glass
fill 18 66 40 21 68 40 minecraft:tinted_glass
fill -21 66 72 -17 68 72 minecraft:tinted_glass
fill -13 66 72 -9 68 72 minecraft:tinted_glass
fill -5 66 72 -1 68 72 minecraft:tinted_glass
fill 4 66 72 8 68 72 minecraft:tinted_glass
fill 12 66 72 16 68 72 minecraft:tinted_glass
fill -24 66 44 -24 68 48 minecraft:tinted_glass
fill 24 66 44 24 68 48 minecraft:tinted_glass
fill -24 66 52 -24 68 56 minecraft:tinted_glass
fill 24 66 52 24 68 56 minecraft:tinted_glass
fill -24 66 60 -24 68 64 minecraft:tinted_glass
fill 24 66 60 24 68 64 minecraft:tinted_glass
fill -19 65 45 19 69 45 minecraft:light_gray_concrete
fill -19 65 67 19 69 67 minecraft:light_gray_concrete
fill -19 65 45 -19 69 67 minecraft:light_gray_concrete
fill 19 65 45 19 69 67 minecraft:light_gray_concrete
fill -19 65 56 19 69 56 minecraft:light_gray_concrete
fill 14 65 57 14 69 66 minecraft:light_gray_concrete
fill -2 65 40 1 67 40 minecraft:air
fill -3 68 40 2 68 40 minecraft:red_concrete
fill -2 65 45 1 67 45 minecraft:air
fill 19 65 50 19 67 51 minecraft:air
fill -19 65 50 -19 67 51 minecraft:air
setblock -18 70 42 minecraft:sea_lantern
setblock -18 70 69 minecraft:sea_lantern
setblock -8 70 42 minecraft:sea_lantern
setblock -8 70 69 minecraft:sea_lantern
setblock 2 70 42 minecraft:sea_lantern
setblock 2 70 69 minecraft:sea_lantern
setblock 12 70 42 minecraft:sea_lantern
setblock 12 70 69 minecraft:sea_lantern
setblock 20 70 42 minecraft:sea_lantern
setblock 20 70 69 minecraft:sea_lantern
setblock -21 70 50 minecraft:sea_lantern
setblock 21 70 50 minecraft:sea_lantern
setblock -21 70 58 minecraft:sea_lantern
setblock 21 70 58 minecraft:sea_lantern
setblock -21 70 65 minecraft:sea_lantern
setblock 21 70 65 minecraft:sea_lantern
fill -6 65 47 2 65 47 minecraft:smooth_quartz
fill -6 66 47 2 66 47 minecraft:dark_oak_slab[type=bottom]
setblock -2 65 48 minecraft:lectern[facing=south]
fill 6 65 54 16 67 54 minecraft:black_concrete
fill -16 65 54 -8 67 54 minecraft:black_concrete
fill -16 65 46 -10 65 46 minecraft:red_concrete
setblock 10 64 49 minecraft:spruce_planks
setblock 14 64 49 minecraft:spruce_planks
fill -18 65 51 -18 66 53 minecraft:white_wool
fill -7 65 57 -7 69 66 minecraft:light_gray_concrete
fill 3 65 57 3 69 66 minecraft:light_gray_concrete
fill -13 65 67 -13 67 67 minecraft:air
fill -2 65 67 -2 67 67 minecraft:air
fill 8 65 67 8 67 67 minecraft:air
fill -17 65 58 -14 65 58 minecraft:smooth_quartz
setblock -16 66 58 minecraft:lectern[facing=south]
fill -18 65 57 -18 66 59 minecraft:iron_block
fill -10 65 65 -8 66 66 minecraft:iron_block
fill -17 65 65 -14 65 66 minecraft:white_wool
fill -6 65 57 -6 66 63 minecraft:iron_block
fill -1 65 57 2 66 57 minecraft:iron_block
fill -4 65 65 0 65 65 minecraft:white_wool
fill 5 65 58 10 65 58 minecraft:smooth_quartz
setblock 7 66 58 minecraft:lectern[facing=south]
fill 4 65 57 4 66 57 minecraft:barrel
setblock 11 64 62 minecraft:spruce_planks
setblock 0 70 50 minecraft:sea_lantern
setblock -10 70 50 minecraft:sea_lantern
setblock 10 70 50 minecraft:sea_lantern
setblock -13 70 62 minecraft:sea_lantern
setblock -2 70 62 minecraft:sea_lantern
setblock 8 70 62 minecraft:sea_lantern
setblock -6 70 69 minecraft:sea_lantern
setblock 6 70 69 minecraft:sea_lantern
setblock 16 70 69 minecraft:sea_lantern
fill 15 70 57 18 70 66 minecraft:air
fill 15 64 65 18 64 66 minecraft:polished_andesite
fill 19 65 65 19 67 66 minecraft:air
fill 15 65 64 16 65 64 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 15 66 63 16 66 63 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 15 67 62 16 67 62 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 15 68 61 16 68 61 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 15 69 60 16 69 60 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 15 70 59 16 70 59 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill -24 71 40 24 71 72 minecraft:polished_andesite
fill -24 72 40 24 76 72 minecraft:air
fill -24 77 40 24 77 72 minecraft:smooth_quartz
fill -24 72 40 -24 76 72 minecraft:light_gray_concrete
fill 24 72 40 24 76 72 minecraft:light_gray_concrete
fill -24 72 40 24 76 40 minecraft:light_gray_concrete
fill -24 72 72 24 76 72 minecraft:light_gray_concrete
fill -21 73 40 -18 75 40 minecraft:tinted_glass
fill -13 73 40 -10 75 40 minecraft:tinted_glass
fill -8 73 40 -5 75 40 minecraft:tinted_glass
fill 5 73 40 8 75 40 minecraft:tinted_glass
fill 12 73 40 15 75 40 minecraft:tinted_glass
fill 18 73 40 21 75 40 minecraft:tinted_glass
fill -21 73 72 -17 75 72 minecraft:tinted_glass
fill -13 73 72 -9 75 72 minecraft:tinted_glass
fill -5 73 72 -1 75 72 minecraft:tinted_glass
fill 4 73 72 8 75 72 minecraft:tinted_glass
fill 12 73 72 16 75 72 minecraft:tinted_glass
fill -24 73 44 -24 75 48 minecraft:tinted_glass
fill 24 73 44 24 75 48 minecraft:tinted_glass
fill -24 73 52 -24 75 56 minecraft:tinted_glass
fill 24 73 52 24 75 56 minecraft:tinted_glass
fill -24 73 60 -24 75 64 minecraft:tinted_glass
fill 24 73 60 24 75 64 minecraft:tinted_glass
fill -19 72 45 19 76 45 minecraft:light_gray_concrete
fill -19 72 67 19 76 67 minecraft:light_gray_concrete
fill -19 72 45 -19 76 67 minecraft:light_gray_concrete
fill 19 72 45 19 76 67 minecraft:light_gray_concrete
fill -19 72 56 19 76 56 minecraft:light_gray_concrete
fill 14 72 57 14 76 66 minecraft:light_gray_concrete
fill 19 72 50 19 74 51 minecraft:air
fill -19 72 50 -19 74 51 minecraft:air
setblock -18 77 42 minecraft:sea_lantern
setblock -18 77 69 minecraft:sea_lantern
setblock -8 77 42 minecraft:sea_lantern
setblock -8 77 69 minecraft:sea_lantern
setblock 2 77 42 minecraft:sea_lantern
setblock 2 77 69 minecraft:sea_lantern
setblock 12 77 42 minecraft:sea_lantern
setblock 12 77 69 minecraft:sea_lantern
setblock 20 77 42 minecraft:sea_lantern
setblock 20 77 69 minecraft:sea_lantern
setblock -21 77 50 minecraft:sea_lantern
setblock 21 77 50 minecraft:sea_lantern
setblock -21 77 58 minecraft:sea_lantern
setblock 21 77 58 minecraft:sea_lantern
setblock -21 77 65 minecraft:sea_lantern
setblock 21 77 65 minecraft:sea_lantern
fill -3 72 46 -3 76 55 minecraft:light_gray_concrete
fill -11 72 45 -10 74 45 minecraft:air
fill 8 72 45 9 74 45 minecraft:air
fill -3 72 57 -3 76 66 minecraft:light_gray_concrete
fill -11 72 67 -11 74 67 minecraft:air
fill 6 72 67 6 74 67 minecraft:air
fill -17 72 54 -6 74 54 minecraft:black_concrete
fill -14 72 50 -8 72 50 minecraft:smooth_quartz
setblock -11 73 50 minecraft:lectern[facing=north]
setblock -16 72 47 minecraft:red_concrete
fill 2 72 50 10 72 50 minecraft:spruce_planks
setblock 2 76 50 minecraft:sea_lantern
setblock 10 76 50 minecraft:sea_lantern
fill -16 72 59 -8 72 59 minecraft:smooth_quartz
setblock -12 73 59 minecraft:lectern[facing=south]
fill -17 72 57 -17 73 60 minecraft:bookshelf
fill 0 72 59 8 72 59 minecraft:smooth_quartz
setblock 4 73 59 minecraft:lectern[facing=south]
fill 12 72 57 12 73 60 minecraft:bookshelf
setblock -10 77 49 minecraft:sea_lantern
setblock -10 77 62 minecraft:sea_lantern
setblock 8 77 49 minecraft:sea_lantern
setblock 8 77 62 minecraft:sea_lantern
fill 15 71 57 18 71 66 minecraft:air
fill 15 77 57 18 77 66 minecraft:air
fill 15 71 57 18 71 58 minecraft:polished_andesite
fill 15 71 58 16 71 58 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 19 72 57 19 74 58 minecraft:air
fill 17 72 59 18 72 59 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 17 73 60 18 73 60 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 17 74 61 18 74 61 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 17 75 62 18 75 62 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 17 76 63 18 76 63 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 17 77 64 18 77 64 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill -24 78 40 24 78 72 minecraft:polished_andesite
fill -24 79 40 24 83 72 minecraft:air
fill -24 84 40 24 84 72 minecraft:light_gray_concrete
fill -24 79 40 -24 83 72 minecraft:light_gray_concrete
fill 24 79 40 24 83 72 minecraft:light_gray_concrete
fill -24 79 40 24 83 40 minecraft:light_gray_concrete
fill -24 79 72 24 83 72 minecraft:light_gray_concrete
fill -21 80 40 -18 82 40 minecraft:tinted_glass
fill -13 80 40 -10 82 40 minecraft:tinted_glass
fill -8 80 40 -5 82 40 minecraft:tinted_glass
fill 5 80 40 8 82 40 minecraft:tinted_glass
fill 12 80 40 15 82 40 minecraft:tinted_glass
fill 18 80 40 21 82 40 minecraft:tinted_glass
fill -21 80 72 -17 82 72 minecraft:tinted_glass
fill -13 80 72 -9 82 72 minecraft:tinted_glass
fill -5 80 72 -1 82 72 minecraft:tinted_glass
fill 4 80 72 8 82 72 minecraft:tinted_glass
fill 12 80 72 16 82 72 minecraft:tinted_glass
fill -24 80 44 -24 82 48 minecraft:tinted_glass
fill 24 80 44 24 82 48 minecraft:tinted_glass
fill -24 80 52 -24 82 56 minecraft:tinted_glass
fill 24 80 52 24 82 56 minecraft:tinted_glass
fill -24 80 60 -24 82 64 minecraft:tinted_glass
fill 24 80 60 24 82 64 minecraft:tinted_glass
fill -19 79 45 19 83 45 minecraft:light_gray_concrete
fill -19 79 67 19 83 67 minecraft:light_gray_concrete
fill -19 79 45 -19 83 67 minecraft:light_gray_concrete
fill 19 79 45 19 83 67 minecraft:light_gray_concrete
fill -19 79 56 19 83 56 minecraft:light_gray_concrete
fill 14 79 57 14 83 66 minecraft:light_gray_concrete
fill 19 79 50 19 81 51 minecraft:air
fill -19 79 50 -19 81 51 minecraft:air
setblock -18 84 42 minecraft:sea_lantern
setblock -18 84 69 minecraft:sea_lantern
setblock -8 84 42 minecraft:sea_lantern
setblock -8 84 69 minecraft:sea_lantern
setblock 2 84 42 minecraft:sea_lantern
setblock 2 84 69 minecraft:sea_lantern
setblock 12 84 42 minecraft:sea_lantern
setblock 12 84 69 minecraft:sea_lantern
setblock 20 84 42 minecraft:sea_lantern
setblock 20 84 69 minecraft:sea_lantern
setblock -21 84 50 minecraft:sea_lantern
setblock 21 84 50 minecraft:sea_lantern
setblock -21 84 58 minecraft:sea_lantern
setblock 21 84 58 minecraft:sea_lantern
setblock -21 84 65 minecraft:sea_lantern
setblock 21 84 65 minecraft:sea_lantern
fill -3 79 46 -3 83 55 minecraft:light_gray_concrete
fill -11 79 45 -10 81 45 minecraft:air
fill 8 79 45 9 81 45 minecraft:air
fill -17 79 47 -5 80 47 minecraft:bookshelf
fill -17 79 54 -5 79 54 minecraft:barrel
fill 0 79 54 10 80 54 minecraft:white_wool
setblock 6 78 50 minecraft:spruce_planks
fill -3 79 57 -3 83 66 minecraft:light_gray_concrete
fill -11 79 67 -11 81 67 minecraft:air
fill 6 79 67 6 81 67 minecraft:air
fill -17 79 58 -5 80 58 minecraft:iron_block
fill -17 79 65 -6 79 65 minecraft:barrel
fill 0 79 58 0 80 60 minecraft:iron_block
fill 4 79 58 4 80 60 minecraft:iron_block
fill 8 79 58 8 80 60 minecraft:iron_block
setblock -10 84 49 minecraft:sea_lantern
setblock -10 84 62 minecraft:sea_lantern
setblock 8 84 49 minecraft:sea_lantern
setblock 8 84 62 minecraft:sea_lantern
fill 15 78 57 18 78 66 minecraft:air
fill 15 78 65 18 78 66 minecraft:polished_andesite
fill 17 78 65 18 78 65 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 19 79 65 19 81 66 minecraft:air

tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-3 D棟 地上1F〜3F 総合防災センター (Y64/71/78) を生成しました。","color":"green"}]
