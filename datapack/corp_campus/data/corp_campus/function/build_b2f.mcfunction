# Step 1-2: B棟2F テスト客室 建築生成 (X:40..64, Z:0..24, 床Y=71, 室内Y=72..76, 天井Y=77)
# 参照: blueprint/corporate_campus_mvp_blueprint.xlsx シート『B棟2F_Y71』
# 実行方法: /function corp_campus:build_b2f
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X

# --- 1. 床 (Y=71): polished_diorite / 天井 (Y=77): smooth_quartz / 室内 (Y=72..76): air ---
fill 40 71 0 64 71 24 minecraft:polished_diorite
fill 40 72 0 64 76 24 minecraft:air
fill 40 77 0 64 77 24 minecraft:smooth_quartz

# --- 2. メインEVシャフト (1Fと同座標 X=43..46, Z=21..24, 北向き乗り場 Z=20) ---
setblock 43 71 21 minecraft:gray_concrete
setblock 43 71 22 minecraft:gray_concrete
setblock 43 71 23 minecraft:gray_concrete
setblock 43 71 24 minecraft:gray_concrete
setblock 44 71 21 minecraft:gray_concrete
setblock 44 71 24 minecraft:gray_concrete
setblock 45 71 21 minecraft:gray_concrete
setblock 45 71 24 minecraft:gray_concrete
setblock 46 71 21 minecraft:gray_concrete
setblock 46 71 22 minecraft:gray_concrete
setblock 46 71 23 minecraft:gray_concrete
setblock 46 71 24 minecraft:gray_concrete
setblock 44 71 22 minecraft:smooth_stone_slab
setblock 45 71 22 minecraft:smooth_stone_slab
setblock 44 71 23 minecraft:smooth_stone_slab
setblock 45 71 23 minecraft:smooth_stone_slab
fill 43 72 21 43 76 21 minecraft:gray_concrete
fill 43 72 22 43 76 22 minecraft:gray_concrete
fill 43 72 23 43 76 23 minecraft:gray_concrete
fill 43 72 24 43 76 24 minecraft:gray_concrete
fill 44 72 21 44 76 21 minecraft:gray_concrete
fill 44 72 24 44 76 24 minecraft:gray_concrete
fill 45 72 21 45 76 21 minecraft:gray_concrete
fill 45 72 24 45 76 24 minecraft:gray_concrete
fill 46 72 21 46 76 21 minecraft:gray_concrete
fill 46 72 22 46 76 22 minecraft:gray_concrete
fill 46 72 23 46 76 23 minecraft:gray_concrete
fill 46 72 24 46 76 24 minecraft:gray_concrete
fill 44 72 21 45 74 21 minecraft:air
fill 44 75 21 44 76 21 minecraft:gray_concrete
fill 45 75 21 45 76 21 minecraft:gray_concrete
fill 44 77 22 45 77 23 minecraft:air

# --- 3. 記号別セル (設計図 B棟2F_Y71 と1:1) ---
# ホテルベッド: X=42..43, Z=4..6 の3台(向き=東)、X=44 は通路
setblock 42 72 4 minecraft:white_bed[facing=east,part=foot]
setblock 43 72 4 minecraft:white_bed[facing=east,part=head]
setblock 42 72 5 minecraft:white_bed[facing=east,part=foot]
setblock 43 72 5 minecraft:white_bed[facing=east,part=head]
setblock 42 72 6 minecraft:white_bed[facing=east,part=foot]
setblock 43 72 6 minecraft:white_bed[facing=east,part=head]
fill 40 72 0 40 76 0 minecraft:smooth_quartz
fill 41 72 0 41 76 0 minecraft:smooth_quartz
fill 42 72 0 42 76 0 minecraft:smooth_quartz
fill 43 72 0 43 76 0 minecraft:smooth_quartz
fill 44 72 0 44 76 0 minecraft:smooth_quartz
fill 45 72 0 45 76 0 minecraft:smooth_quartz
fill 46 72 0 46 76 0 minecraft:smooth_quartz
fill 47 72 0 47 76 0 minecraft:smooth_quartz
fill 48 72 0 48 76 0 minecraft:smooth_quartz
fill 49 72 0 49 76 0 minecraft:smooth_quartz
fill 50 72 0 50 76 0 minecraft:smooth_quartz
fill 51 72 0 51 76 0 minecraft:smooth_quartz
fill 52 72 0 52 76 0 minecraft:smooth_quartz
fill 53 72 0 53 76 0 minecraft:smooth_quartz
fill 54 72 0 54 76 0 minecraft:smooth_quartz
fill 55 72 0 55 76 0 minecraft:smooth_quartz
fill 56 72 0 56 76 0 minecraft:smooth_quartz
fill 57 72 0 57 76 0 minecraft:smooth_quartz
fill 58 72 0 58 76 0 minecraft:smooth_quartz
fill 59 72 0 59 76 0 minecraft:smooth_quartz
fill 60 72 0 60 76 0 minecraft:smooth_quartz
fill 61 72 0 61 76 0 minecraft:smooth_quartz
fill 62 72 0 62 76 0 minecraft:smooth_quartz
fill 63 72 0 63 76 0 minecraft:smooth_quartz
fill 64 72 0 64 76 0 minecraft:smooth_quartz
fill 40 72 1 40 76 1 minecraft:smooth_quartz
fill 54 72 1 54 76 1 minecraft:light_gray_concrete
fill 64 72 1 64 76 1 minecraft:smooth_quartz
fill 40 72 2 40 76 2 minecraft:smooth_quartz
setblock 48 72 2 minecraft:dark_oak_slab[type=bottom]
setblock 49 72 2 minecraft:dark_oak_slab[type=bottom]
setblock 50 72 2 minecraft:lectern[facing=south]
setblock 51 72 2 minecraft:dark_oak_slab[type=bottom]
setblock 52 72 2 minecraft:dark_oak_slab[type=bottom]
fill 54 72 2 54 76 2 minecraft:light_gray_concrete
fill 64 72 2 64 76 2 minecraft:smooth_quartz
fill 40 72 3 40 76 3 minecraft:tinted_glass
fill 54 72 3 54 76 3 minecraft:light_gray_concrete
fill 64 72 3 64 76 3 minecraft:smooth_quartz
fill 40 72 4 40 76 4 minecraft:tinted_glass
fill 54 72 4 54 76 4 minecraft:light_gray_concrete
fill 64 72 4 64 76 4 minecraft:smooth_quartz
fill 40 72 5 40 76 5 minecraft:tinted_glass
fill 54 72 5 54 76 5 minecraft:light_gray_concrete
fill 64 72 5 64 76 5 minecraft:smooth_quartz
fill 40 72 6 40 76 6 minecraft:tinted_glass
fill 54 72 6 54 76 6 minecraft:light_gray_concrete
fill 64 72 6 64 76 6 minecraft:smooth_quartz
fill 40 72 7 40 76 7 minecraft:tinted_glass
fill 54 72 7 54 76 7 minecraft:light_gray_concrete
fill 64 72 7 64 76 7 minecraft:smooth_quartz
fill 40 72 8 40 76 8 minecraft:tinted_glass
setblock 50 72 8 minecraft:quartz_block
fill 50 73 8 50 76 8 minecraft:glass_pane
setblock 51 72 8 minecraft:quartz_block
fill 51 73 8 51 76 8 minecraft:glass_pane
setblock 52 72 8 minecraft:quartz_block
fill 52 73 8 52 76 8 minecraft:glass_pane
setblock 53 72 8 minecraft:quartz_block
fill 53 73 8 53 76 8 minecraft:glass_pane
fill 64 72 8 64 76 8 minecraft:smooth_quartz
fill 40 72 9 40 76 9 minecraft:tinted_glass
setblock 50 72 9 minecraft:quartz_block
fill 50 73 9 50 76 9 minecraft:glass_pane
setblock 53 72 9 minecraft:quartz_block
fill 53 73 9 53 76 9 minecraft:glass_pane
fill 64 72 9 64 76 9 minecraft:smooth_quartz
fill 40 72 10 40 76 10 minecraft:tinted_glass
setblock 50 72 10 minecraft:quartz_block
fill 50 73 10 50 76 10 minecraft:glass_pane
setblock 53 72 10 minecraft:quartz_block
fill 53 73 10 53 76 10 minecraft:glass_pane
fill 64 72 10 64 76 10 minecraft:smooth_quartz
fill 40 72 11 40 76 11 minecraft:tinted_glass
setblock 50 72 11 minecraft:quartz_block
fill 50 73 11 50 76 11 minecraft:glass_pane
setblock 53 72 11 minecraft:quartz_block
fill 53 73 11 53 76 11 minecraft:glass_pane
fill 64 72 11 64 76 11 minecraft:smooth_quartz
fill 40 72 12 40 76 12 minecraft:smooth_quartz
setblock 50 72 12 minecraft:quartz_block
fill 50 73 12 50 76 12 minecraft:glass_pane
setblock 51 72 12 minecraft:quartz_block
fill 51 73 12 51 76 12 minecraft:glass_pane
setblock 52 72 12 minecraft:quartz_block
fill 52 73 12 52 76 12 minecraft:glass_pane
setblock 53 72 12 minecraft:quartz_block
fill 53 73 12 53 76 12 minecraft:glass_pane
fill 64 72 12 64 76 12 minecraft:smooth_quartz
fill 40 72 13 40 76 13 minecraft:smooth_quartz
fill 54 72 13 54 76 13 minecraft:light_gray_concrete
fill 64 72 13 64 76 13 minecraft:smooth_quartz
fill 40 72 14 40 76 14 minecraft:smooth_quartz
fill 41 72 14 41 76 14 minecraft:light_gray_concrete
fill 42 72 14 42 76 14 minecraft:light_gray_concrete
fill 43 72 14 43 76 14 minecraft:light_gray_concrete
fill 44 72 14 44 76 14 minecraft:light_gray_concrete
setblock 45 72 14 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock 45 73 14 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false,powered=false]
setblock 45 74 14 minecraft:light_gray_concrete
setblock 45 75 14 minecraft:light_gray_concrete
setblock 45 76 14 minecraft:light_gray_concrete
fill 46 72 14 46 76 14 minecraft:light_gray_concrete
fill 47 72 14 47 76 14 minecraft:light_gray_concrete
fill 48 72 14 48 76 14 minecraft:light_gray_concrete
fill 49 72 14 49 76 14 minecraft:light_gray_concrete
fill 50 72 14 50 76 14 minecraft:light_gray_concrete
fill 51 72 14 51 76 14 minecraft:light_gray_concrete
fill 52 72 14 52 76 14 minecraft:light_gray_concrete
fill 53 72 14 53 76 14 minecraft:light_gray_concrete
fill 54 72 14 54 76 14 minecraft:light_gray_concrete
fill 64 72 14 64 76 14 minecraft:smooth_quartz
fill 40 72 15 40 76 15 minecraft:smooth_quartz
fill 54 72 15 54 76 15 minecraft:light_gray_concrete
fill 64 72 15 64 76 15 minecraft:smooth_quartz
fill 40 72 16 40 76 16 minecraft:smooth_quartz
fill 54 72 16 54 76 16 minecraft:light_gray_concrete
fill 64 72 16 64 76 16 minecraft:smooth_quartz
fill 40 72 17 40 76 17 minecraft:smooth_quartz
fill 54 72 17 54 76 17 minecraft:light_gray_concrete
fill 64 72 17 64 76 17 minecraft:smooth_quartz
fill 40 72 18 40 76 18 minecraft:smooth_quartz
fill 54 72 18 54 76 18 minecraft:light_gray_concrete
fill 64 72 18 64 76 18 minecraft:smooth_quartz
fill 40 72 19 40 76 19 minecraft:smooth_quartz
fill 54 72 19 54 76 19 minecraft:light_gray_concrete
fill 64 72 19 64 76 19 minecraft:smooth_quartz
fill 40 72 20 40 76 20 minecraft:smooth_quartz
fill 54 72 20 54 76 20 minecraft:light_gray_concrete
fill 64 72 20 64 76 20 minecraft:smooth_quartz
fill 40 72 21 40 76 21 minecraft:smooth_quartz
fill 43 72 21 43 76 21 minecraft:gray_concrete
fill 44 75 21 44 76 21 minecraft:gray_concrete
fill 45 75 21 45 76 21 minecraft:gray_concrete
fill 46 72 21 46 76 21 minecraft:gray_concrete
fill 54 72 21 54 76 21 minecraft:light_gray_concrete
fill 64 72 21 64 76 21 minecraft:smooth_quartz
fill 40 72 22 40 76 22 minecraft:smooth_quartz
fill 43 72 22 43 76 22 minecraft:gray_concrete
fill 46 72 22 46 76 22 minecraft:gray_concrete
fill 54 72 22 54 76 22 minecraft:light_gray_concrete
fill 64 72 22 64 76 22 minecraft:smooth_quartz
fill 40 72 23 40 76 23 minecraft:smooth_quartz
fill 43 72 23 43 76 23 minecraft:gray_concrete
fill 46 72 23 46 76 23 minecraft:gray_concrete
fill 54 72 23 54 76 23 minecraft:light_gray_concrete
fill 64 72 23 64 76 23 minecraft:smooth_quartz
fill 40 72 24 40 76 24 minecraft:smooth_quartz
fill 43 72 24 43 76 24 minecraft:gray_concrete
fill 44 72 24 44 76 24 minecraft:gray_concrete
fill 45 72 24 45 76 24 minecraft:gray_concrete
fill 46 72 24 46 76 24 minecraft:gray_concrete
fill 54 72 24 54 76 24 minecraft:light_gray_concrete
fill 55 72 24 55 76 24 minecraft:light_gray_concrete
fill 56 72 24 56 76 24 minecraft:light_gray_concrete
fill 57 72 24 57 76 24 minecraft:light_gray_concrete
fill 58 72 24 58 76 24 minecraft:light_gray_concrete
fill 59 72 24 59 76 24 minecraft:light_gray_concrete
fill 60 72 24 60 76 24 minecraft:light_gray_concrete
fill 61 72 24 61 76 24 minecraft:light_gray_concrete
fill 62 72 24 62 76 24 minecraft:light_gray_concrete
fill 63 72 24 63 76 24 minecraft:light_gray_concrete
fill 64 72 24 64 76 24 minecraft:smooth_quartz

tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 1-2 B棟2F テスト客室 (Y=71) を生成しました。","color":"green"}]
