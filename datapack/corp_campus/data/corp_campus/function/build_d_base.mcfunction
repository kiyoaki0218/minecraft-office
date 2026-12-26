# Step 1-3: D棟B1F監視室 (X:8..24, Z:40..56, 床Y=56) & B2F牢屋 (床Y=48) 建築生成
# 参照: blueprint/corporate_campus_mvp_blueprint.xlsx シート『D棟B1F監視室_Y56』『D棟B2F牢屋_Y48』
# 実行方法: /function corp_campus:build_d_base
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X

# --- 1. 構造体: B2F牢屋 (床48/室内49..53/天井54) → B1F監視室 (床56/室内57..61/天井62) ---
fill 8 48 40 24 48 56 minecraft:polished_diorite
fill 8 49 40 24 53 56 minecraft:air
fill 8 54 40 24 54 56 minecraft:polished_deepslate
fill 8 55 40 24 55 56 minecraft:stone
fill 8 56 40 24 56 56 minecraft:polished_diorite
fill 8 57 40 24 61 56 minecraft:air
fill 8 62 40 24 62 56 minecraft:polished_deepslate
fill 8 63 40 24 63 56 minecraft:stone

# --- 2. D棟B2F 牢屋 (Y=48, 室内49..53) ---
fill 8 49 40 8 53 40 minecraft:polished_deepslate
fill 9 49 40 9 53 40 minecraft:polished_deepslate
fill 10 49 40 10 53 40 minecraft:polished_deepslate
fill 11 49 40 11 53 40 minecraft:polished_deepslate
fill 12 49 40 12 53 40 minecraft:polished_deepslate
fill 13 49 40 13 53 40 minecraft:polished_deepslate
fill 14 49 40 14 53 40 minecraft:polished_deepslate
fill 15 49 40 15 53 40 minecraft:polished_deepslate
fill 16 49 40 16 53 40 minecraft:polished_deepslate
fill 17 49 40 17 53 40 minecraft:polished_deepslate
fill 18 49 40 18 53 40 minecraft:polished_deepslate
fill 19 49 40 19 53 40 minecraft:polished_deepslate
fill 20 49 40 20 53 40 minecraft:polished_deepslate
fill 21 49 40 21 53 40 minecraft:polished_deepslate
fill 22 49 40 22 53 40 minecraft:polished_deepslate
fill 23 49 40 23 53 40 minecraft:polished_deepslate
fill 24 49 40 24 53 40 minecraft:polished_deepslate
fill 8 49 41 8 53 41 minecraft:polished_deepslate
fill 14 49 41 14 53 41 minecraft:light_gray_concrete
fill 24 49 41 24 53 41 minecraft:polished_deepslate
fill 8 49 42 8 53 42 minecraft:polished_deepslate
fill 14 49 42 14 53 42 minecraft:light_gray_concrete
setblock 16 49 42 minecraft:dark_oak_slab[type=bottom]
setblock 17 49 42 minecraft:dark_oak_slab[type=bottom]
setblock 18 49 42 minecraft:dark_oak_slab[type=bottom]
setblock 19 49 42 minecraft:dark_oak_slab[type=bottom]
fill 24 49 42 24 53 42 minecraft:polished_deepslate
fill 8 49 43 8 53 43 minecraft:polished_deepslate
fill 14 49 43 14 53 43 minecraft:light_gray_concrete
fill 24 49 43 24 53 43 minecraft:polished_deepslate
fill 8 49 44 8 53 44 minecraft:polished_deepslate
fill 14 49 44 14 53 44 minecraft:light_gray_concrete
fill 24 49 44 24 53 44 minecraft:polished_deepslate
fill 8 49 45 8 53 45 minecraft:polished_deepslate
fill 9 49 45 9 53 45 minecraft:light_gray_concrete
fill 10 49 45 10 53 45 minecraft:light_gray_concrete
fill 11 49 45 11 53 45 minecraft:light_gray_concrete
fill 12 49 45 12 53 45 minecraft:light_gray_concrete
fill 13 49 45 13 53 45 minecraft:light_gray_concrete
fill 14 49 45 14 53 45 minecraft:light_gray_concrete
fill 15 49 45 15 51 45 minecraft:tinted_glass
fill 15 52 45 15 53 45 minecraft:polished_deepslate
fill 16 49 45 16 51 45 minecraft:tinted_glass
fill 16 52 45 16 53 45 minecraft:polished_deepslate
fill 17 49 45 17 51 45 minecraft:tinted_glass
fill 17 52 45 17 53 45 minecraft:polished_deepslate
fill 18 49 45 18 51 45 minecraft:tinted_glass
fill 18 52 45 18 53 45 minecraft:polished_deepslate
fill 19 49 45 19 53 45 minecraft:light_gray_concrete
fill 20 49 45 20 53 45 minecraft:light_gray_concrete
fill 21 49 45 21 53 45 minecraft:light_gray_concrete
fill 22 49 45 22 53 45 minecraft:light_gray_concrete
fill 23 49 45 23 53 45 minecraft:light_gray_concrete
setblock 24 49 45 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false,powered=false]
setblock 24 50 45 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false,powered=false]
setblock 24 51 45 minecraft:polished_deepslate
setblock 24 52 45 minecraft:polished_deepslate
setblock 24 53 45 minecraft:polished_deepslate
fill 8 49 46 8 53 46 minecraft:polished_deepslate
fill 15 49 46 15 53 46 minecraft:light_gray_concrete
setblock 24 49 46 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false,powered=false]
setblock 24 50 46 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false,powered=false]
setblock 24 51 46 minecraft:polished_deepslate
setblock 24 52 46 minecraft:polished_deepslate
setblock 24 53 46 minecraft:polished_deepslate
fill 8 49 47 8 53 47 minecraft:polished_deepslate
setblock 10 49 47 minecraft:white_bed[facing=south,part=foot]
fill 15 49 47 15 53 47 minecraft:iron_bars
setblock 24 49 47 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false,powered=false]
setblock 24 50 47 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false,powered=false]
setblock 24 51 47 minecraft:polished_deepslate
setblock 24 52 47 minecraft:polished_deepslate
setblock 24 53 47 minecraft:polished_deepslate
fill 8 49 48 8 53 48 minecraft:polished_deepslate
setblock 10 49 48 minecraft:white_bed[facing=south,part=head]
fill 15 49 48 15 53 48 minecraft:iron_bars
fill 24 49 48 24 53 48 minecraft:polished_deepslate
fill 8 49 49 8 53 49 minecraft:polished_deepslate
setblock 15 49 49 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false,powered=false]
setblock 15 50 49 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false,powered=false]
setblock 15 51 49 minecraft:light_gray_concrete
setblock 15 52 49 minecraft:light_gray_concrete
setblock 15 53 49 minecraft:light_gray_concrete
fill 24 49 49 24 53 49 minecraft:polished_deepslate
fill 8 49 50 8 53 50 minecraft:polished_deepslate
fill 15 49 50 15 53 50 minecraft:iron_bars
fill 18 49 50 18 53 50 minecraft:light_gray_concrete
fill 19 49 50 19 53 50 minecraft:light_gray_concrete
fill 20 49 50 20 53 50 minecraft:light_gray_concrete
fill 21 49 50 21 53 50 minecraft:light_gray_concrete
fill 22 49 50 22 53 50 minecraft:light_gray_concrete
fill 23 49 50 23 53 50 minecraft:light_gray_concrete
fill 24 49 50 24 53 50 minecraft:polished_deepslate
fill 8 49 51 8 53 51 minecraft:polished_deepslate
fill 15 49 51 15 53 51 minecraft:iron_bars
fill 18 49 51 18 53 51 minecraft:light_gray_concrete
setblock 20 49 51 minecraft:dark_oak_slab[type=bottom]
setblock 21 49 51 minecraft:dark_oak_slab[type=bottom]
setblock 22 49 51 minecraft:dark_oak_slab[type=bottom]
fill 24 49 51 24 53 51 minecraft:polished_deepslate
fill 8 49 52 8 53 52 minecraft:polished_deepslate
fill 15 49 52 15 53 52 minecraft:iron_bars
setblock 18 49 52 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false,powered=false]
setblock 18 50 52 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false,powered=false]
setblock 18 51 52 minecraft:light_gray_concrete
setblock 18 52 52 minecraft:light_gray_concrete
setblock 18 53 52 minecraft:light_gray_concrete
setblock 20 49 52 minecraft:dark_oak_slab[type=bottom]
setblock 21 49 52 minecraft:dark_oak_slab[type=bottom]
setblock 22 49 52 minecraft:dark_oak_slab[type=bottom]
fill 24 49 52 24 53 52 minecraft:polished_deepslate
fill 8 49 53 8 53 53 minecraft:polished_deepslate
fill 15 49 53 15 53 53 minecraft:iron_bars
fill 18 49 53 18 53 53 minecraft:light_gray_concrete
fill 24 49 53 24 53 53 minecraft:polished_deepslate
fill 8 49 54 8 53 54 minecraft:polished_deepslate
fill 9 49 54 9 53 54 minecraft:light_gray_concrete
fill 10 49 54 10 53 54 minecraft:light_gray_concrete
fill 11 49 54 11 53 54 minecraft:light_gray_concrete
fill 12 49 54 12 53 54 minecraft:light_gray_concrete
fill 13 49 54 13 53 54 minecraft:light_gray_concrete
fill 14 49 54 14 53 54 minecraft:light_gray_concrete
fill 15 49 54 15 53 54 minecraft:light_gray_concrete
fill 18 49 54 18 53 54 minecraft:light_gray_concrete
fill 24 49 54 24 53 54 minecraft:polished_deepslate
fill 8 49 55 8 53 55 minecraft:polished_deepslate
fill 24 49 55 24 53 55 minecraft:polished_deepslate
fill 8 49 56 8 53 56 minecraft:polished_deepslate
fill 9 49 56 9 53 56 minecraft:polished_deepslate
fill 10 49 56 10 53 56 minecraft:polished_deepslate
fill 11 49 56 11 53 56 minecraft:polished_deepslate
fill 12 49 56 12 53 56 minecraft:polished_deepslate
fill 13 49 56 13 53 56 minecraft:polished_deepslate
fill 14 49 56 14 53 56 minecraft:polished_deepslate
fill 15 49 56 15 53 56 minecraft:polished_deepslate
fill 16 49 56 16 53 56 minecraft:polished_deepslate
fill 17 49 56 17 53 56 minecraft:polished_deepslate
fill 18 49 56 18 53 56 minecraft:polished_deepslate
fill 19 49 56 19 53 56 minecraft:polished_deepslate
fill 20 49 56 20 53 56 minecraft:polished_deepslate
fill 21 49 56 21 53 56 minecraft:polished_deepslate
fill 22 49 56 22 53 56 minecraft:polished_deepslate
fill 23 49 56 23 53 56 minecraft:polished_deepslate
fill 24 49 56 24 53 56 minecraft:polished_deepslate

# --- 3. D棟B1F 監視室 (Y=56, 室内57..61) ---
fill 8 57 40 8 61 40 minecraft:polished_deepslate
fill 9 57 40 9 61 40 minecraft:polished_deepslate
fill 10 57 40 10 61 40 minecraft:polished_deepslate
fill 11 57 40 11 61 40 minecraft:polished_deepslate
fill 12 57 40 12 61 40 minecraft:polished_deepslate
fill 13 57 40 13 61 40 minecraft:polished_deepslate
fill 14 57 40 14 61 40 minecraft:polished_deepslate
setblock 15 57 40 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false,powered=false]
setblock 15 58 40 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false,powered=false]
setblock 15 59 40 minecraft:polished_deepslate
setblock 15 60 40 minecraft:polished_deepslate
setblock 15 61 40 minecraft:polished_deepslate
setblock 16 57 40 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false,powered=false]
setblock 16 58 40 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false,powered=false]
setblock 16 59 40 minecraft:polished_deepslate
setblock 16 60 40 minecraft:polished_deepslate
setblock 16 61 40 minecraft:polished_deepslate
setblock 17 57 40 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false,powered=false]
setblock 17 58 40 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false,powered=false]
setblock 17 59 40 minecraft:polished_deepslate
setblock 17 60 40 minecraft:polished_deepslate
setblock 17 61 40 minecraft:polished_deepslate
fill 18 57 40 18 61 40 minecraft:polished_deepslate
fill 19 57 40 19 61 40 minecraft:polished_deepslate
fill 20 57 40 20 61 40 minecraft:polished_deepslate
fill 21 57 40 21 61 40 minecraft:polished_deepslate
fill 22 57 40 22 61 40 minecraft:polished_deepslate
fill 23 57 40 23 61 40 minecraft:polished_deepslate
fill 24 57 40 24 61 40 minecraft:polished_deepslate
fill 8 57 41 8 61 41 minecraft:polished_deepslate
fill 14 57 41 14 61 41 minecraft:light_gray_concrete
fill 24 57 41 24 61 41 minecraft:polished_deepslate
fill 8 57 42 8 61 42 minecraft:polished_deepslate
fill 14 57 42 14 61 42 minecraft:light_gray_concrete
fill 24 57 42 24 61 42 minecraft:polished_deepslate
fill 8 57 43 8 61 43 minecraft:polished_deepslate
fill 14 57 43 14 61 43 minecraft:light_gray_concrete
fill 24 57 43 24 61 43 minecraft:polished_deepslate
fill 8 57 44 8 61 44 minecraft:polished_deepslate
fill 14 57 44 14 61 44 minecraft:light_gray_concrete
fill 24 57 44 24 61 44 minecraft:polished_deepslate
fill 8 57 45 8 61 45 minecraft:polished_deepslate
fill 24 57 45 24 61 45 minecraft:polished_deepslate
fill 8 57 46 8 61 46 minecraft:polished_deepslate
fill 24 57 46 24 61 46 minecraft:polished_deepslate
fill 8 57 47 8 61 47 minecraft:polished_deepslate
setblock 14 57 47 minecraft:dark_oak_slab[type=bottom]
setblock 15 57 47 minecraft:dark_oak_slab[type=bottom]
setblock 16 57 47 minecraft:dark_oak_slab[type=bottom]
setblock 17 57 47 minecraft:dark_oak_slab[type=bottom]
setblock 18 57 47 minecraft:dark_oak_slab[type=bottom]
fill 24 57 47 24 61 47 minecraft:polished_deepslate
fill 8 57 48 8 61 48 minecraft:polished_deepslate
setblock 14 57 48 minecraft:dark_oak_slab[type=bottom]
setblock 15 57 48 minecraft:dark_oak_slab[type=bottom]
setblock 16 57 48 minecraft:lectern[facing=north]
setblock 17 57 48 minecraft:dark_oak_slab[type=bottom]
setblock 18 57 48 minecraft:dark_oak_slab[type=bottom]
fill 24 57 48 24 61 48 minecraft:polished_deepslate
fill 8 57 49 8 61 49 minecraft:polished_deepslate
setblock 14 57 49 minecraft:dark_oak_slab[type=bottom]
setblock 15 57 49 minecraft:dark_oak_slab[type=bottom]
setblock 16 57 49 minecraft:dark_oak_slab[type=bottom]
setblock 17 57 49 minecraft:dark_oak_slab[type=bottom]
setblock 18 57 49 minecraft:dark_oak_slab[type=bottom]
fill 24 57 49 24 61 49 minecraft:polished_deepslate
fill 8 57 50 8 61 50 minecraft:polished_deepslate
fill 24 57 50 24 61 50 minecraft:polished_deepslate
fill 8 57 51 8 61 51 minecraft:polished_deepslate
fill 24 57 51 24 61 51 minecraft:polished_deepslate
fill 8 57 52 8 61 52 minecraft:polished_deepslate
fill 24 57 52 24 61 52 minecraft:polished_deepslate
fill 8 57 53 8 61 53 minecraft:polished_deepslate
fill 24 57 53 24 61 53 minecraft:polished_deepslate
fill 8 57 54 8 61 54 minecraft:polished_deepslate
fill 12 57 54 12 59 54 minecraft:black_concrete
fill 13 57 54 13 59 54 minecraft:black_concrete
fill 14 57 54 14 59 54 minecraft:black_concrete
fill 15 57 54 15 59 54 minecraft:black_concrete
fill 16 57 54 16 59 54 minecraft:black_concrete
fill 17 57 54 17 59 54 minecraft:black_concrete
fill 18 57 54 18 59 54 minecraft:black_concrete
fill 19 57 54 19 59 54 minecraft:black_concrete
fill 20 57 54 20 59 54 minecraft:black_concrete
fill 24 57 54 24 61 54 minecraft:polished_deepslate
fill 8 57 55 8 61 55 minecraft:polished_deepslate
fill 24 57 55 24 61 55 minecraft:polished_deepslate
fill 8 57 56 8 61 56 minecraft:polished_deepslate
fill 9 57 56 9 61 56 minecraft:polished_deepslate
fill 10 57 56 10 61 56 minecraft:polished_deepslate
fill 11 57 56 11 61 56 minecraft:polished_deepslate
fill 12 57 56 12 61 56 minecraft:polished_deepslate
fill 13 57 56 13 61 56 minecraft:polished_deepslate
fill 14 57 56 14 61 56 minecraft:polished_deepslate
fill 15 57 56 15 61 56 minecraft:polished_deepslate
fill 16 57 56 16 61 56 minecraft:polished_deepslate
fill 17 57 56 17 61 56 minecraft:polished_deepslate
fill 18 57 56 18 61 56 minecraft:polished_deepslate
fill 19 57 56 19 61 56 minecraft:polished_deepslate
fill 20 57 56 20 61 56 minecraft:polished_deepslate
fill 21 57 56 21 61 56 minecraft:polished_deepslate
fill 22 57 56 22 61 56 minecraft:polished_deepslate
fill 23 57 56 23 61 56 minecraft:polished_deepslate
fill 24 57 56 24 61 56 minecraft:polished_deepslate

# --- 4. 階段/保安EVシャフト (X=10..12, Z=41..43, B1F 56 ⇄ B2F 48 を梯子で接続) ---
# B2F側: 3x3外周を装甲壁、東面 (12,42) の Y=49..50 を出入口に開放
fill 10 49 41 10 53 41 minecraft:polished_deepslate
fill 10 49 42 10 53 42 minecraft:polished_deepslate
fill 10 49 43 10 53 43 minecraft:polished_deepslate
fill 11 49 41 11 53 41 minecraft:polished_deepslate
fill 11 49 43 11 53 43 minecraft:polished_deepslate
fill 12 49 41 12 53 41 minecraft:polished_deepslate
fill 12 51 42 12 53 42 minecraft:polished_deepslate
fill 12 49 43 12 53 43 minecraft:polished_deepslate
fill 11 54 42 11 56 42 minecraft:air
# 中間スラブとB1F床を抜く
# B1F側: 3x3外周を装甲壁、東面 (12,42) の Y=57..58 を出入口に開放
fill 10 57 41 10 61 41 minecraft:polished_deepslate
fill 10 57 42 10 61 42 minecraft:polished_deepslate
fill 10 57 43 10 61 43 minecraft:polished_deepslate
fill 11 57 41 11 61 41 minecraft:polished_deepslate
fill 11 57 43 11 61 43 minecraft:polished_deepslate
fill 12 57 41 12 61 41 minecraft:polished_deepslate
fill 12 59 42 12 61 42 minecraft:polished_deepslate
fill 12 57 43 12 61 43 minecraft:polished_deepslate
# 梯子: (11,49..60,42) 西壁付け (facing=east)
setblock 11 49 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 50 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 51 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 52 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 53 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 54 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 55 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 56 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 57 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 58 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 59 42 minecraft:ladder[facing=east,waterlogged=false]
setblock 11 60 42 minecraft:ladder[facing=east,waterlogged=false]

# --- 5. 設計補完: B2Fシャフト前室 (13,49,44) から東側へ出る保安扉 (14,49..50,44) ---
# ※Excel『D棟B2F牢屋_Y48』では Y=44 の X=14 がS壁で前室が行き止まりのため、1箇所だけ扉を追加
setblock 14 49 44 minecraft:iron_door[facing=east,half=lower,hinge=left,open=false,powered=false]
setblock 14 50 44 minecraft:iron_door[facing=east,half=upper,hinge=left,open=false,powered=false]
setblock 14 51 44 minecraft:light_gray_concrete
setblock 14 52 44 minecraft:light_gray_concrete
setblock 14 53 44 minecraft:light_gray_concrete
# ※Excel『D棟B2F牢屋_Y48』では Z=45 の壁 (X=19..23) が北側廊下と南側区画を完全に分断するため、保安扉を1箇所追加
setblock 19 49 45 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock 19 50 45 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false,powered=false]
setblock 19 51 45 minecraft:light_gray_concrete
setblock 19 52 45 minecraft:light_gray_concrete
setblock 19 53 45 minecraft:light_gray_concrete

tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 1-3 D棟B1F監視室 (Y=56) / B2F牢屋 (Y=48) を生成しました。","color":"green"}]
