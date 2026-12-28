# Step 4-1: B棟2F フル拡張 (北側 X40..88,Z-32..-1 / 東側 X65..88,Z0..24 / 南側 X40..88,Z25..32)
# 既存MVP 2F (テスト客室 X40..54, Z0..14 / EVロビー) は壊さず、壁に開口を追加。
# 実行方法: /function corp_campus:build_b2f_ext （build_b2f の後に実行）
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X

fill 40 71 -32 88 71 -1 minecraft:polished_diorite
fill 40 72 -32 88 76 -1 minecraft:air
fill 40 77 -32 88 77 -1 minecraft:smooth_quartz
fill 40 72 -32 40 76 -1 minecraft:smooth_quartz
fill 40 72 -32 88 76 -32 minecraft:smooth_quartz
fill 88 72 -32 88 76 -1 minecraft:smooth_quartz
fill 43 73 -32 46 75 -32 minecraft:tinted_glass
fill 50 73 -32 53 75 -32 minecraft:tinted_glass
fill 57 73 -32 60 75 -32 minecraft:tinted_glass
fill 65 73 -32 68 75 -32 minecraft:tinted_glass
fill 71 73 -32 74 75 -32 minecraft:tinted_glass
fill 84 74 -32 86 75 -32 minecraft:tinted_glass
fill 40 73 -30 40 75 -27 minecraft:tinted_glass
fill 40 73 -20 40 75 -17 minecraft:tinted_glass
fill 40 73 -12 40 75 -9 minecraft:tinted_glass
fill 88 73 -29 88 75 -25 minecraft:tinted_glass
fill 88 73 -16 88 75 -12 minecraft:tinted_glass
fill 88 73 -9 88 75 -6 minecraft:tinted_glass
fill 41 72 -5 78 76 -5 minecraft:light_gray_concrete
fill 84 72 -5 87 76 -5 minecraft:light_gray_concrete
fill 56 72 -31 56 76 -6 minecraft:light_gray_concrete
fill 68 72 -31 68 76 -6 minecraft:light_gray_concrete
fill 78 72 -31 78 76 -5 minecraft:light_gray_concrete
fill 83 72 -31 83 76 -5 minecraft:light_gray_concrete
fill 83 72 -21 88 76 -21 minecraft:light_gray_concrete
fill 47 72 -5 48 74 -5 minecraft:air
fill 61 72 -5 62 74 -5 minecraft:air
fill 72 72 -5 73 74 -5 minecraft:air
fill 83 72 -11 83 73 -10 minecraft:air
fill 54 72 20 54 74 22 minecraft:air
fill 57 72 0 59 74 0 minecraft:air
fill 64 72 10 64 74 12 minecraft:air
fill 65 71 0 88 71 24 minecraft:polished_diorite
fill 65 72 0 88 76 24 minecraft:air
fill 65 77 0 88 77 24 minecraft:smooth_quartz
fill 88 72 0 88 76 24 minecraft:smooth_quartz
fill 65 72 24 88 76 24 minecraft:smooth_quartz
fill 69 72 0 88 76 0 minecraft:light_gray_concrete
fill 88 73 2 88 75 7 minecraft:tinted_glass
fill 88 73 14 88 75 19 minecraft:tinted_glass
fill 69 72 1 69 76 23 minecraft:light_gray_concrete
fill 69 72 5 69 74 6 minecraft:air
fill 69 72 17 69 74 18 minecraft:air
fill 70 72 12 87 76 12 minecraft:light_gray_concrete
fill 40 71 25 88 71 32 minecraft:polished_diorite
fill 40 72 25 88 76 32 minecraft:air
fill 40 77 25 88 77 32 minecraft:smooth_quartz
fill 40 72 25 40 76 32 minecraft:smooth_quartz
fill 88 72 25 88 76 32 minecraft:smooth_quartz
fill 40 72 32 88 76 32 minecraft:smooth_quartz
fill 43 73 32 46 75 32 minecraft:tinted_glass
fill 51 73 32 54 75 32 minecraft:tinted_glass
fill 59 73 32 62 75 32 minecraft:tinted_glass
fill 67 73 32 70 75 32 minecraft:tinted_glass
fill 75 73 32 78 75 32 minecraft:tinted_glass
fill 82 73 32 85 75 32 minecraft:tinted_glass
fill 40 73 27 40 75 29 minecraft:tinted_glass
fill 88 73 27 88 75 29 minecraft:tinted_glass
fill 41 72 27 87 76 27 minecraft:light_gray_concrete
fill 65 72 24 68 74 24 minecraft:air
fill 47 72 27 48 74 27 minecraft:air
fill 62 72 27 63 74 27 minecraft:air
fill 78 72 27 79 74 27 minecraft:air
fill 55 72 28 55 76 31 minecraft:light_gray_concrete
fill 69 72 28 69 76 31 minecraft:light_gray_concrete
setblock 44 77 26 minecraft:sea_lantern
setblock 52 77 26 minecraft:sea_lantern
setblock 60 77 26 minecraft:sea_lantern
setblock 68 77 26 minecraft:sea_lantern
setblock 76 77 26 minecraft:sea_lantern
setblock 85 77 26 minecraft:sea_lantern
fill 84 71 -31 87 71 -22 minecraft:air
fill 84 77 -31 87 77 -22 minecraft:air
fill 84 71 -31 87 71 -30 minecraft:polished_diorite
fill 84 71 -30 85 71 -30 minecraft:oak_stairs[facing=north,half=bottom,shape=straight]
fill 86 72 -29 87 72 -29 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 86 73 -28 87 73 -28 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 86 74 -27 87 74 -27 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 86 75 -26 87 75 -26 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 86 76 -25 87 76 -25 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 86 77 -24 87 77 -24 minecraft:oak_stairs[facing=south,half=bottom,shape=straight]
fill 83 72 -31 83 74 -30 minecraft:air
fill 42 72 29 47 72 29 minecraft:white_wool
fill 42 72 31 45 73 31 minecraft:barrel
setblock 50 71 31 minecraft:spruce_planks
setblock 50 72 31 minecraft:brown_carpet
fill 57 72 31 66 73 31 minecraft:bookshelf
fill 58 72 29 58 72 29 minecraft:iron_block
fill 61 72 29 61 72 29 minecraft:iron_block
fill 64 72 29 64 72 29 minecraft:iron_block
setblock 60 73 29 minecraft:lectern[facing=north]
fill 71 72 31 85 73 31 minecraft:bookshelf
fill 74 72 29 84 73 29 minecraft:iron_block
setblock 47 77 30 minecraft:sea_lantern
setblock 63 77 30 minecraft:sea_lantern
setblock 78 77 30 minecraft:sea_lantern
setblock 44 77 -3 minecraft:sea_lantern
setblock 50 77 -3 minecraft:sea_lantern
setblock 56 77 -3 minecraft:sea_lantern
setblock 62 77 -3 minecraft:sea_lantern
setblock 68 77 -3 minecraft:sea_lantern
setblock 74 77 -3 minecraft:sea_lantern
setblock 80 77 -3 minecraft:sea_lantern
setblock 86 77 -3 minecraft:sea_lantern
setblock 81 77 -29 minecraft:sea_lantern
setblock 81 77 -22 minecraft:sea_lantern
setblock 81 77 -15 minecraft:sea_lantern
setblock 81 77 -8 minecraft:sea_lantern
setblock 66 77 3 minecraft:sea_lantern
setblock 66 77 9 minecraft:sea_lantern
setblock 66 77 15 minecraft:sea_lantern
setblock 66 77 21 minecraft:sea_lantern
setblock 46 77 -25 minecraft:sea_lantern
setblock 50 77 -12 minecraft:sea_lantern
setblock 58 77 -25 minecraft:sea_lantern
setblock 64 77 -12 minecraft:sea_lantern
setblock 70 77 -25 minecraft:sea_lantern
setblock 75 77 -12 minecraft:sea_lantern
setblock 85 77 -16 minecraft:sea_lantern
setblock 85 77 -10 minecraft:sea_lantern
setblock 76 77 5 minecraft:sea_lantern
setblock 83 77 8 minecraft:sea_lantern
setblock 76 77 15 minecraft:sea_lantern
setblock 83 77 20 minecraft:sea_lantern
setblock 42 72 -29 minecraft:white_bed[facing=east,part=foot]
setblock 43 72 -29 minecraft:white_bed[facing=east,part=head]
setblock 42 72 -26 minecraft:white_bed[facing=east,part=foot]
setblock 43 72 -26 minecraft:white_bed[facing=east,part=head]
setblock 50 72 -8 minecraft:lectern[facing=south]
fill 51 72 -8 52 72 -8 minecraft:dark_oak_slab[type=bottom]
fill 55 72 -31 55 74 -27 minecraft:smooth_quartz
setblock 54 72 -30 minecraft:cauldron
setblock 49 72 -16 minecraft:white_wool
fill 58 72 -25 64 73 -25 minecraft:bookshelf
fill 58 72 -19 64 73 -19 minecraft:bookshelf
fill 58 72 -13 64 73 -13 minecraft:bookshelf
setblock 58 72 -8 minecraft:lectern[facing=south]
fill 66 72 -10 66 72 -8 minecraft:dark_oak_slab[type=bottom]
fill 70 72 -7 76 72 -7 minecraft:smooth_quartz
setblock 71 72 -25 minecraft:spruce_planks
setblock 71 73 -25 minecraft:brown_carpet
setblock 75 72 -25 minecraft:spruce_planks
setblock 75 73 -25 minecraft:brown_carpet
setblock 71 72 -18 minecraft:spruce_planks
setblock 71 73 -18 minecraft:brown_carpet
setblock 75 72 -18 minecraft:spruce_planks
setblock 75 73 -18 minecraft:brown_carpet
setblock 71 72 -11 minecraft:spruce_planks
setblock 71 73 -11 minecraft:brown_carpet
setblock 75 72 -11 minecraft:spruce_planks
setblock 75 73 -11 minecraft:brown_carpet
fill 77 72 -28 77 73 -28 minecraft:bookshelf
fill 77 72 -22 77 73 -22 minecraft:bookshelf
fill 77 72 -15 77 73 -15 minecraft:bookshelf
fill 87 72 -19 87 73 -19 minecraft:bookshelf
fill 87 72 -18 87 73 -18 minecraft:bookshelf
fill 87 72 -17 87 73 -17 minecraft:bookshelf
fill 87 72 -16 87 73 -16 minecraft:bookshelf
fill 87 72 -15 87 73 -15 minecraft:bookshelf
fill 84 72 -20 84 72 -17 minecraft:barrel
setblock 73 72 2 minecraft:quartz_stairs[facing=south,half=bottom,shape=straight]
setblock 73 73 2 minecraft:black_concrete
setblock 76 72 2 minecraft:quartz_stairs[facing=south,half=bottom,shape=straight]
setblock 76 73 2 minecraft:black_concrete
setblock 79 72 2 minecraft:quartz_stairs[facing=south,half=bottom,shape=straight]
setblock 79 73 2 minecraft:black_concrete
fill 71 72 9 79 72 9 minecraft:smooth_quartz
fill 82 72 2 86 72 2 minecraft:smooth_quartz
setblock 84 73 2 minecraft:lectern[facing=north]
fill 71 72 16 80 72 16 minecraft:smooth_quartz
fill 72 74 21 80 74 21 minecraft:iron_bars
setblock 82 72 15 minecraft:white_wool
setblock 83 72 15 minecraft:white_wool
setblock 82 72 16 minecraft:white_wool
setblock 85 72 22 minecraft:lectern[facing=south]
tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-1 B棟2F 拡張 (北:医務室・書店・カフェ2F / 東:ATM・クリーニング / 階段室) を生成しました。","color":"green"}]


