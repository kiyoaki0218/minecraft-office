# Step 1-1: B棟1F 建築生成 (X:40..64, Z:0..24, 床Y=64, 室内Y=65..69, 天井Y=70)
# 参照: blueprint/corporate_campus_mvp_blueprint.xlsx シート『B棟1F_Y64』
# 実行方法: /function corp_campus:build_b1f
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X

# --- 1. 床 (Y=64): oak_planks / 天井 (Y=70): smooth_quartz / 室内 (Y=65..69): air ---
fill 40 64 0 64 64 24 minecraft:oak_planks
fill 40 65 0 64 69 24 minecraft:air
fill 40 70 0 64 70 24 minecraft:smooth_quartz

# --- 2. メインEVシャフト (X=43..46, Z=21..24, 北向き乗り場 Z=20) ---
setblock 43 64 21 minecraft:gray_concrete
setblock 43 64 22 minecraft:gray_concrete
setblock 43 64 23 minecraft:gray_concrete
setblock 43 64 24 minecraft:gray_concrete
setblock 44 64 21 minecraft:gray_concrete
setblock 44 64 24 minecraft:gray_concrete
setblock 45 64 21 minecraft:gray_concrete
setblock 45 64 24 minecraft:gray_concrete
setblock 46 64 21 minecraft:gray_concrete
setblock 46 64 22 minecraft:gray_concrete
setblock 46 64 23 minecraft:gray_concrete
setblock 46 64 24 minecraft:gray_concrete
setblock 44 64 22 minecraft:smooth_stone_slab
setblock 45 64 22 minecraft:smooth_stone_slab
setblock 44 64 23 minecraft:smooth_stone_slab
setblock 45 64 23 minecraft:smooth_stone_slab
fill 43 65 21 43 69 21 minecraft:gray_concrete
fill 43 65 22 43 69 22 minecraft:gray_concrete
fill 43 65 23 43 69 23 minecraft:gray_concrete
fill 43 65 24 43 69 24 minecraft:gray_concrete
fill 44 65 21 44 69 21 minecraft:gray_concrete
fill 44 65 24 44 69 24 minecraft:gray_concrete
fill 45 65 21 45 69 21 minecraft:gray_concrete
fill 45 65 24 45 69 24 minecraft:gray_concrete
fill 46 65 21 46 69 21 minecraft:gray_concrete
fill 46 65 22 46 69 22 minecraft:gray_concrete
fill 46 65 23 46 69 23 minecraft:gray_concrete
fill 46 65 24 46 69 24 minecraft:gray_concrete
fill 44 65 21 45 67 21 minecraft:air
fill 44 68 21 44 69 21 minecraft:gray_concrete
fill 45 68 21 45 69 21 minecraft:gray_concrete
fill 44 70 22 45 70 23 minecraft:air

# --- 3. 記号別セル (設計図 B棟1F_Y64 と1:1) ---
fill 40 65 0 40 69 0 minecraft:smooth_quartz
fill 41 65 0 41 69 0 minecraft:smooth_quartz
fill 42 65 0 42 69 0 minecraft:smooth_quartz
fill 43 65 0 43 69 0 minecraft:smooth_quartz
fill 44 65 0 44 69 0 minecraft:smooth_quartz
fill 45 65 0 45 69 0 minecraft:smooth_quartz
fill 46 65 0 46 69 0 minecraft:smooth_quartz
fill 47 65 0 47 69 0 minecraft:smooth_quartz
fill 48 65 0 48 69 0 minecraft:smooth_quartz
fill 49 65 0 49 69 0 minecraft:smooth_quartz
fill 50 65 0 50 69 0 minecraft:smooth_quartz
fill 51 65 0 51 69 0 minecraft:smooth_quartz
fill 52 65 0 52 69 0 minecraft:smooth_quartz
fill 53 65 0 53 69 0 minecraft:smooth_quartz
fill 54 65 0 54 69 0 minecraft:smooth_quartz
fill 55 65 0 55 69 0 minecraft:smooth_quartz
fill 56 65 0 56 69 0 minecraft:smooth_quartz
fill 57 65 0 57 69 0 minecraft:smooth_quartz
fill 58 65 0 58 69 0 minecraft:smooth_quartz
fill 59 65 0 59 69 0 minecraft:smooth_quartz
fill 60 65 0 60 69 0 minecraft:smooth_quartz
fill 61 65 0 61 69 0 minecraft:smooth_quartz
fill 62 65 0 62 69 0 minecraft:smooth_quartz
fill 63 65 0 63 69 0 minecraft:smooth_quartz
fill 64 65 0 64 69 0 minecraft:smooth_quartz
fill 40 65 1 40 69 1 minecraft:smooth_quartz
fill 42 65 1 42 66 1 minecraft:bookshelf
setblock 45 65 1 minecraft:quartz_stairs[facing=south,half=bottom,shape=straight]
setblock 46 65 1 minecraft:quartz_stairs[facing=south,half=bottom,shape=straight]
setblock 47 65 1 minecraft:quartz_stairs[facing=south,half=bottom,shape=straight]
fill 51 65 1 51 69 1 minecraft:smooth_quartz
fill 52 65 1 52 69 1 minecraft:light_gray_concrete
setblock 53 65 1 minecraft:smoker
setblock 61 65 1 minecraft:cauldron
setblock 62 65 1 minecraft:iron_block
setblock 63 65 1 minecraft:smoker
fill 64 65 1 64 69 1 minecraft:smooth_quartz
fill 40 65 2 40 69 2 minecraft:smooth_quartz
fill 42 65 2 42 66 2 minecraft:bookshelf
fill 51 65 2 51 69 2 minecraft:smooth_quartz
fill 52 65 2 52 69 2 minecraft:light_gray_concrete
setblock 55 65 2 minecraft:cauldron
setblock 56 65 2 minecraft:iron_block
setblock 57 65 2 minecraft:smoker
setblock 61 65 2 minecraft:cauldron
setblock 62 65 2 minecraft:iron_block
setblock 63 65 2 minecraft:smoker
fill 64 65 2 64 69 2 minecraft:smooth_quartz
fill 40 65 3 40 69 3 minecraft:smooth_quartz
fill 42 65 3 42 66 3 minecraft:bookshelf
setblock 48 65 3 minecraft:ice
setblock 48 66 3 minecraft:white_stained_glass
fill 51 65 3 51 69 3 minecraft:smooth_quartz
fill 52 65 3 52 69 3 minecraft:light_gray_concrete
setblock 63 65 3 minecraft:cauldron
fill 64 65 3 64 69 3 minecraft:smooth_quartz
fill 40 65 4 40 69 4 minecraft:smooth_quartz
fill 42 65 4 42 66 4 minecraft:bookshelf
setblock 48 65 4 minecraft:ice
setblock 48 66 4 minecraft:white_stained_glass
fill 51 65 4 51 69 4 minecraft:smooth_quartz
fill 52 65 4 52 69 4 minecraft:light_gray_concrete
setblock 55 65 4 minecraft:iron_block
setblock 56 65 4 minecraft:smoker
setblock 57 65 4 minecraft:cauldron
setblock 61 65 4 minecraft:iron_block
fill 64 65 4 64 69 4 minecraft:smooth_quartz
fill 40 65 5 40 69 5 minecraft:smooth_quartz
fill 42 65 5 42 66 5 minecraft:bookshelf
setblock 48 65 5 minecraft:ice
setblock 48 66 5 minecraft:white_stained_glass
fill 51 65 5 51 69 5 minecraft:smooth_quartz
setblock 52 65 5 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false,powered=false]
setblock 52 66 5 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false,powered=false]
setblock 52 67 5 minecraft:light_gray_concrete
setblock 52 68 5 minecraft:light_gray_concrete
setblock 52 69 5 minecraft:light_gray_concrete
setblock 63 65 5 minecraft:smoker
fill 64 65 5 64 69 5 minecraft:smooth_quartz
fill 40 65 6 40 69 6 minecraft:smooth_quartz
fill 42 65 6 42 66 6 minecraft:bookshelf
fill 51 65 6 51 69 6 minecraft:smooth_quartz
fill 52 65 6 52 69 6 minecraft:light_gray_concrete
setblock 63 65 6 minecraft:cauldron
fill 64 65 6 64 69 6 minecraft:smooth_quartz
fill 40 65 7 40 69 7 minecraft:smooth_quartz
fill 51 65 7 51 69 7 minecraft:smooth_quartz
fill 52 65 7 52 69 7 minecraft:light_gray_concrete
fill 64 65 7 64 69 7 minecraft:smooth_quartz
fill 40 65 8 40 69 8 minecraft:smooth_quartz
fill 41 65 8 41 69 8 minecraft:light_gray_concrete
fill 42 65 8 42 69 8 minecraft:light_gray_concrete
fill 43 65 8 43 69 8 minecraft:light_gray_concrete
fill 44 65 8 44 69 8 minecraft:light_gray_concrete
fill 45 65 8 45 67 8 minecraft:light_blue_stained_glass
fill 45 68 8 45 69 8 minecraft:smooth_quartz
fill 46 65 8 46 67 8 minecraft:light_blue_stained_glass
fill 46 68 8 46 69 8 minecraft:smooth_quartz
fill 47 65 8 47 67 8 minecraft:light_blue_stained_glass
fill 47 68 8 47 69 8 minecraft:smooth_quartz
fill 48 65 8 48 69 8 minecraft:light_gray_concrete
fill 49 65 8 49 69 8 minecraft:light_gray_concrete
fill 50 65 8 50 69 8 minecraft:light_gray_concrete
fill 51 65 8 51 69 8 minecraft:light_gray_concrete
fill 52 65 8 52 69 8 minecraft:light_gray_concrete
setblock 53 65 8 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock 53 66 8 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false,powered=false]
setblock 53 67 8 minecraft:light_gray_concrete
setblock 53 68 8 minecraft:light_gray_concrete
setblock 53 69 8 minecraft:light_gray_concrete
fill 54 65 8 54 69 8 minecraft:light_gray_concrete
setblock 55 65 8 minecraft:smooth_quartz_slab[type=bottom]
setblock 56 65 8 minecraft:smooth_quartz_slab[type=bottom]
setblock 57 65 8 minecraft:smooth_quartz_slab[type=bottom]
setblock 58 65 8 minecraft:smooth_quartz_slab[type=bottom]
fill 59 65 8 59 69 8 minecraft:light_gray_concrete
fill 60 65 8 60 69 8 minecraft:light_gray_concrete
fill 61 65 8 61 69 8 minecraft:light_gray_concrete
fill 62 65 8 62 69 8 minecraft:light_gray_concrete
fill 63 65 8 63 69 8 minecraft:light_gray_concrete
fill 64 65 8 64 69 8 minecraft:smooth_quartz
fill 40 65 9 40 69 9 minecraft:smooth_quartz
setblock 45 65 9 minecraft:dark_oak_slab[type=bottom]
setblock 45 66 9 minecraft:lectern[facing=south]
fill 51 65 9 51 69 9 minecraft:light_gray_concrete
fill 64 65 9 64 69 9 minecraft:smooth_quartz
# ※テーブル席の天面: 仕様書の spruce_carpet は存在しないブロックIDのため、同系色の brown_carpet で代用
fill 40 65 10 40 69 10 minecraft:smooth_quartz
fill 44 65 10 44 66 10 minecraft:polished_blackstone_wall
fill 51 65 10 51 69 10 minecraft:light_gray_concrete
setblock 54 65 10 minecraft:spruce_planks
setblock 54 66 10 minecraft:brown_carpet
setblock 55 65 10 minecraft:spruce_planks
setblock 55 66 10 minecraft:brown_carpet
setblock 58 65 10 minecraft:spruce_planks
setblock 58 66 10 minecraft:brown_carpet
setblock 59 65 10 minecraft:spruce_planks
setblock 59 66 10 minecraft:brown_carpet
setblock 62 65 10 minecraft:spruce_planks
setblock 62 66 10 minecraft:brown_carpet
fill 64 65 10 64 69 10 minecraft:smooth_quartz
fill 40 65 11 40 67 11 minecraft:light_blue_stained_glass
fill 40 68 11 40 69 11 minecraft:smooth_quartz
fill 44 65 11 44 66 11 minecraft:polished_blackstone_wall
fill 49 65 11 49 66 11 minecraft:polished_blackstone_wall
fill 51 65 11 51 69 11 minecraft:light_gray_concrete
setblock 54 65 11 minecraft:spruce_planks
setblock 54 66 11 minecraft:brown_carpet
setblock 55 65 11 minecraft:spruce_planks
setblock 55 66 11 minecraft:brown_carpet
setblock 58 65 11 minecraft:spruce_planks
setblock 58 66 11 minecraft:brown_carpet
setblock 59 65 11 minecraft:spruce_planks
setblock 59 66 11 minecraft:brown_carpet
setblock 62 65 11 minecraft:spruce_planks
setblock 62 66 11 minecraft:brown_carpet
fill 64 65 11 64 69 11 minecraft:smooth_quartz
fill 40 65 12 40 67 12 minecraft:light_blue_stained_glass
fill 40 68 12 40 69 12 minecraft:smooth_quartz
fill 44 65 12 44 66 12 minecraft:polished_blackstone_wall
fill 49 65 12 49 66 12 minecraft:polished_blackstone_wall
fill 51 65 12 51 69 12 minecraft:light_gray_concrete
fill 64 65 12 64 69 12 minecraft:smooth_quartz
fill 40 65 13 40 67 13 minecraft:light_blue_stained_glass
fill 40 68 13 40 69 13 minecraft:smooth_quartz
fill 44 65 13 44 66 13 minecraft:polished_blackstone_wall
fill 49 65 13 49 66 13 minecraft:polished_blackstone_wall
fill 51 65 13 51 69 13 minecraft:light_gray_concrete
setblock 54 65 13 minecraft:spruce_planks
setblock 54 66 13 minecraft:brown_carpet
setblock 55 65 13 minecraft:spruce_planks
setblock 55 66 13 minecraft:brown_carpet
setblock 58 65 13 minecraft:spruce_planks
setblock 58 66 13 minecraft:brown_carpet
setblock 59 65 13 minecraft:spruce_planks
setblock 59 66 13 minecraft:brown_carpet
setblock 62 65 13 minecraft:spruce_planks
setblock 62 66 13 minecraft:brown_carpet
fill 64 65 13 64 69 13 minecraft:smooth_quartz
fill 40 65 14 40 69 14 minecraft:smooth_quartz
fill 44 65 14 44 66 14 minecraft:polished_blackstone_wall
fill 51 65 14 51 69 14 minecraft:light_gray_concrete
setblock 54 65 14 minecraft:spruce_planks
setblock 54 66 14 minecraft:brown_carpet
setblock 55 65 14 minecraft:spruce_planks
setblock 55 66 14 minecraft:brown_carpet
setblock 58 65 14 minecraft:spruce_planks
setblock 58 66 14 minecraft:brown_carpet
setblock 59 65 14 minecraft:spruce_planks
setblock 59 66 14 minecraft:brown_carpet
setblock 62 65 14 minecraft:spruce_planks
setblock 62 66 14 minecraft:brown_carpet
fill 64 65 14 64 69 14 minecraft:smooth_quartz
fill 40 65 15 40 69 15 minecraft:smooth_quartz
fill 51 65 15 51 69 15 minecraft:light_gray_concrete
fill 64 65 15 64 69 15 minecraft:smooth_quartz
fill 40 65 16 40 69 16 minecraft:smooth_quartz
fill 51 65 16 51 69 16 minecraft:light_gray_concrete
setblock 54 65 16 minecraft:spruce_planks
setblock 54 66 16 minecraft:brown_carpet
setblock 55 65 16 minecraft:spruce_planks
setblock 55 66 16 minecraft:brown_carpet
setblock 58 65 16 minecraft:spruce_planks
setblock 58 66 16 minecraft:brown_carpet
setblock 59 65 16 minecraft:spruce_planks
setblock 59 66 16 minecraft:brown_carpet
setblock 62 65 16 minecraft:spruce_planks
setblock 62 66 16 minecraft:brown_carpet
fill 64 65 16 64 69 16 minecraft:smooth_quartz
fill 40 65 17 40 69 17 minecraft:smooth_quartz
fill 51 65 17 51 69 17 minecraft:light_gray_concrete
setblock 54 65 17 minecraft:spruce_planks
setblock 54 66 17 minecraft:brown_carpet
setblock 55 65 17 minecraft:spruce_planks
setblock 55 66 17 minecraft:brown_carpet
setblock 58 65 17 minecraft:spruce_planks
setblock 58 66 17 minecraft:brown_carpet
setblock 59 65 17 minecraft:spruce_planks
setblock 59 66 17 minecraft:brown_carpet
setblock 62 65 17 minecraft:spruce_planks
setblock 62 66 17 minecraft:brown_carpet
fill 64 65 17 64 69 17 minecraft:smooth_quartz
fill 40 65 18 40 69 18 minecraft:smooth_quartz
fill 51 65 18 51 69 18 minecraft:light_gray_concrete
fill 52 65 18 52 69 18 minecraft:light_gray_concrete
fill 53 65 18 53 69 18 minecraft:light_gray_concrete
fill 54 65 18 54 69 18 minecraft:light_gray_concrete
fill 55 65 18 55 69 18 minecraft:light_gray_concrete
fill 56 65 18 56 69 18 minecraft:light_gray_concrete
fill 57 65 18 57 69 18 minecraft:light_gray_concrete
fill 58 65 18 58 69 18 minecraft:light_gray_concrete
fill 59 65 18 59 69 18 minecraft:light_gray_concrete
fill 60 65 18 60 69 18 minecraft:light_gray_concrete
fill 61 65 18 61 69 18 minecraft:light_gray_concrete
fill 62 65 18 62 69 18 minecraft:light_gray_concrete
fill 63 65 18 63 69 18 minecraft:light_gray_concrete
fill 64 65 18 64 69 18 minecraft:smooth_quartz
fill 40 65 19 40 69 19 minecraft:smooth_quartz
setblock 56 65 19 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false,powered=false]
setblock 56 66 19 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false,powered=false]
setblock 56 67 19 minecraft:red_concrete
setblock 56 68 19 minecraft:red_concrete
setblock 56 69 19 minecraft:red_concrete
fill 57 65 19 57 69 19 minecraft:light_gray_concrete
fill 58 65 19 58 69 19 minecraft:light_gray_concrete
fill 59 65 19 59 69 19 minecraft:light_gray_concrete
fill 60 65 19 60 69 19 minecraft:light_gray_concrete
fill 61 65 19 61 69 19 minecraft:light_gray_concrete
fill 62 65 19 62 69 19 minecraft:light_gray_concrete
fill 63 65 19 63 69 19 minecraft:light_gray_concrete
fill 64 65 19 64 69 19 minecraft:smooth_quartz
fill 40 65 20 40 69 20 minecraft:smooth_quartz
fill 56 65 20 56 69 20 minecraft:light_gray_concrete
fill 64 65 20 64 69 20 minecraft:smooth_quartz
fill 40 65 21 40 69 21 minecraft:smooth_quartz
fill 43 65 21 43 69 21 minecraft:gray_concrete
fill 44 68 21 44 69 21 minecraft:gray_concrete
fill 45 68 21 45 69 21 minecraft:gray_concrete
fill 46 65 21 46 69 21 minecraft:gray_concrete
fill 56 65 21 56 69 21 minecraft:light_gray_concrete
fill 64 65 21 64 69 21 minecraft:smooth_quartz
fill 40 65 22 40 69 22 minecraft:smooth_quartz
fill 43 65 22 43 69 22 minecraft:gray_concrete
fill 46 65 22 46 69 22 minecraft:gray_concrete
fill 56 65 22 56 69 22 minecraft:light_gray_concrete
fill 64 65 22 64 69 22 minecraft:smooth_quartz
fill 40 65 23 40 69 23 minecraft:smooth_quartz
fill 43 65 23 43 69 23 minecraft:gray_concrete
fill 46 65 23 46 69 23 minecraft:gray_concrete
fill 56 65 23 56 69 23 minecraft:light_gray_concrete
fill 64 65 23 64 69 23 minecraft:smooth_quartz
fill 40 65 24 40 69 24 minecraft:smooth_quartz
fill 43 65 24 43 69 24 minecraft:gray_concrete
fill 44 65 24 44 69 24 minecraft:gray_concrete
fill 45 65 24 45 69 24 minecraft:gray_concrete
fill 46 65 24 46 69 24 minecraft:gray_concrete
fill 56 65 24 56 69 24 minecraft:light_gray_concrete
fill 57 65 24 57 69 24 minecraft:light_gray_concrete
fill 58 65 24 58 69 24 minecraft:light_gray_concrete
fill 59 65 24 59 69 24 minecraft:light_gray_concrete
fill 60 65 24 60 69 24 minecraft:light_gray_concrete
fill 61 65 24 61 69 24 minecraft:light_gray_concrete
fill 62 65 24 62 69 24 minecraft:light_gray_concrete
fill 63 65 24 63 69 24 minecraft:light_gray_concrete
fill 64 65 24 64 69 24 minecraft:smooth_quartz

# --- 設計補完: 厨房扉(52,5)の前面 X=51 を開口 / 警報扉(56,19)の先 X=57 を開口 ---
# ※Excelでは X=51,Z=5 がW壁のまま(扉の前に壁) / 警報扉の先 (57,19) がS壁のため、Y=65..67 のみ開放
fill 51 65 5 51 67 5 minecraft:air
fill 57 65 19 57 67 19 minecraft:air

# --- 4. POSレジ (X=45..47, Z=1..2): 決済トリガー用プレート (Phase 2 Step 2-2 で使用) ---
setblock 45 65 2 minecraft:heavy_weighted_pressure_plate
setblock 46 65 2 minecraft:heavy_weighted_pressure_plate
setblock 47 65 2 minecraft:heavy_weighted_pressure_plate

tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 1-1 B棟1F (X:40..64, Z:0..24, Y=64) を生成しました。","color":"green"}]
