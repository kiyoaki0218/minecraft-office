# Step 1-4: L字裏サービス廊下 (Y=48) 建築生成 + B棟EVシャフト最下部 (Y=48..63)
# 南下区間: X:43..46, Z:25..48 / 西進区間: X:25..46, Z:45..48
# 接続: B棟EV最下部 → D棟B2F東扉 D2-IN-01 (24,49..50,45..47)
# 実行方法: /function corp_campus:build_corridor
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X

# --- 1. メインEVシャフト下部 (X=43..46, Z=21..24, Y=48..63) ---
# 外周: gray_concrete / 内部 (44..45,22..23): Y=49..63 air / 床Y=48 polished_diorite
fill 43 48 21 43 63 21 minecraft:gray_concrete
fill 43 48 22 43 63 22 minecraft:gray_concrete
fill 43 48 23 43 63 23 minecraft:gray_concrete
fill 43 48 24 43 63 24 minecraft:gray_concrete
fill 44 48 21 44 63 21 minecraft:gray_concrete
setblock 44 48 24 minecraft:gray_concrete
fill 44 53 24 44 63 24 minecraft:gray_concrete
fill 45 48 21 45 63 21 minecraft:gray_concrete
setblock 45 48 24 minecraft:gray_concrete
fill 45 53 24 45 63 24 minecraft:gray_concrete
fill 46 48 21 46 63 21 minecraft:gray_concrete
fill 46 48 22 46 63 22 minecraft:gray_concrete
fill 46 48 23 46 63 23 minecraft:gray_concrete
fill 46 48 24 46 63 24 minecraft:gray_concrete
fill 44 49 22 45 63 23 minecraft:air
fill 44 48 22 45 48 23 minecraft:polished_diorite
fill 44 49 24 45 52 24 minecraft:air
# 南壁の出入口 (廊下へ)

# --- 2. L字裏サービス廊下 (南下区間 X43..46,Z25..48 / 西進区間 X25..42,Z45..48) ---
# 床Y=48 polished_diorite / 室内Y=49..52 air / 天井Y=53 polished_deepslate
fill 43 48 25 46 48 48 minecraft:polished_diorite
fill 25 48 45 42 48 48 minecraft:polished_diorite
fill 43 49 25 46 52 48 minecraft:air
fill 25 49 45 42 52 48 minecraft:air
fill 43 53 25 46 53 48 minecraft:polished_deepslate
fill 25 53 45 42 53 48 minecraft:polished_deepslate

# --- 3. 廊下外周の壁 (POLISHED_DEEPSLATE, Y=48..52) ※EV接続口とD棟東扉は開放 ---
fill 42 48 25 42 48 25 minecraft:polished_deepslate
fill 42 49 25 42 52 25 minecraft:polished_deepslate
fill 47 48 25 47 48 25 minecraft:polished_deepslate
fill 47 49 25 47 52 25 minecraft:polished_deepslate
fill 42 48 26 42 48 26 minecraft:polished_deepslate
fill 42 49 26 42 52 26 minecraft:polished_deepslate
fill 47 48 26 47 48 26 minecraft:polished_deepslate
fill 47 49 26 47 52 26 minecraft:polished_deepslate
fill 42 48 27 42 48 27 minecraft:polished_deepslate
fill 42 49 27 42 52 27 minecraft:polished_deepslate
fill 47 48 27 47 48 27 minecraft:polished_deepslate
fill 47 49 27 47 52 27 minecraft:polished_deepslate
fill 42 48 28 42 48 28 minecraft:polished_deepslate
fill 42 49 28 42 52 28 minecraft:polished_deepslate
fill 47 48 28 47 48 28 minecraft:polished_deepslate
fill 47 49 28 47 52 28 minecraft:polished_deepslate
fill 42 48 29 42 48 29 minecraft:polished_deepslate
fill 42 49 29 42 52 29 minecraft:polished_deepslate
fill 47 48 29 47 48 29 minecraft:polished_deepslate
fill 47 49 29 47 52 29 minecraft:polished_deepslate
fill 42 48 30 42 48 30 minecraft:polished_deepslate
fill 42 49 30 42 52 30 minecraft:polished_deepslate
fill 47 48 30 47 48 30 minecraft:polished_deepslate
fill 47 49 30 47 52 30 minecraft:polished_deepslate
fill 42 48 31 42 48 31 minecraft:polished_deepslate
fill 42 49 31 42 52 31 minecraft:polished_deepslate
fill 47 48 31 47 48 31 minecraft:polished_deepslate
fill 47 49 31 47 52 31 minecraft:polished_deepslate
fill 42 48 32 42 48 32 minecraft:polished_deepslate
fill 42 49 32 42 52 32 minecraft:polished_deepslate
fill 47 48 32 47 48 32 minecraft:polished_deepslate
fill 47 49 32 47 52 32 minecraft:polished_deepslate
fill 42 48 33 42 48 33 minecraft:polished_deepslate
fill 42 49 33 42 52 33 minecraft:polished_deepslate
fill 47 48 33 47 48 33 minecraft:polished_deepslate
fill 47 49 33 47 52 33 minecraft:polished_deepslate
fill 42 48 34 42 48 34 minecraft:polished_deepslate
fill 42 49 34 42 52 34 minecraft:polished_deepslate
fill 47 48 34 47 48 34 minecraft:polished_deepslate
fill 47 49 34 47 52 34 minecraft:polished_deepslate
fill 42 48 35 42 48 35 minecraft:polished_deepslate
fill 42 49 35 42 52 35 minecraft:polished_deepslate
fill 47 48 35 47 48 35 minecraft:polished_deepslate
fill 47 49 35 47 52 35 minecraft:polished_deepslate
fill 42 48 36 42 48 36 minecraft:polished_deepslate
fill 42 49 36 42 52 36 minecraft:polished_deepslate
fill 47 48 36 47 48 36 minecraft:polished_deepslate
fill 47 49 36 47 52 36 minecraft:polished_deepslate
fill 42 48 37 42 48 37 minecraft:polished_deepslate
fill 42 49 37 42 52 37 minecraft:polished_deepslate
fill 47 48 37 47 48 37 minecraft:polished_deepslate
fill 47 49 37 47 52 37 minecraft:polished_deepslate
fill 42 48 38 42 48 38 minecraft:polished_deepslate
fill 42 49 38 42 52 38 minecraft:polished_deepslate
fill 47 48 38 47 48 38 minecraft:polished_deepslate
fill 47 49 38 47 52 38 minecraft:polished_deepslate
fill 42 48 39 42 48 39 minecraft:polished_deepslate
fill 42 49 39 42 52 39 minecraft:polished_deepslate
fill 47 48 39 47 48 39 minecraft:polished_deepslate
fill 47 49 39 47 52 39 minecraft:polished_deepslate
fill 42 48 40 42 48 40 minecraft:polished_deepslate
fill 42 49 40 42 52 40 minecraft:polished_deepslate
fill 47 48 40 47 48 40 minecraft:polished_deepslate
fill 47 49 40 47 52 40 minecraft:polished_deepslate
fill 42 48 41 42 48 41 minecraft:polished_deepslate
fill 42 49 41 42 52 41 minecraft:polished_deepslate
fill 47 48 41 47 48 41 minecraft:polished_deepslate
fill 47 49 41 47 52 41 minecraft:polished_deepslate
fill 42 48 42 42 48 42 minecraft:polished_deepslate
fill 42 49 42 42 52 42 minecraft:polished_deepslate
fill 47 48 42 47 48 42 minecraft:polished_deepslate
fill 47 49 42 47 52 42 minecraft:polished_deepslate
fill 42 48 43 42 48 43 minecraft:polished_deepslate
fill 42 49 43 42 52 43 minecraft:polished_deepslate
fill 47 48 43 47 48 43 minecraft:polished_deepslate
fill 47 49 43 47 52 43 minecraft:polished_deepslate
fill 25 48 44 42 48 44 minecraft:polished_deepslate
fill 25 49 44 42 52 44 minecraft:polished_deepslate
fill 47 48 44 47 48 44 minecraft:polished_deepslate
fill 47 49 44 47 52 44 minecraft:polished_deepslate
fill 47 48 45 47 48 45 minecraft:polished_deepslate
fill 47 49 45 47 52 45 minecraft:polished_deepslate
fill 47 48 46 47 48 46 minecraft:polished_deepslate
fill 47 49 46 47 52 46 minecraft:polished_deepslate
fill 47 48 47 47 48 47 minecraft:polished_deepslate
fill 47 49 47 47 52 47 minecraft:polished_deepslate
fill 24 48 48 24 48 48 minecraft:polished_deepslate
fill 24 49 48 24 52 48 minecraft:polished_deepslate
fill 47 48 48 47 48 48 minecraft:polished_deepslate
fill 47 49 48 47 52 48 minecraft:polished_deepslate
fill 25 48 49 46 48 49 minecraft:polished_deepslate
fill 25 49 49 46 52 49 minecraft:polished_deepslate

tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 1-4 L字裏サービス廊下 (Y=48) とEV最下部を生成しました。","color":"green"}]
