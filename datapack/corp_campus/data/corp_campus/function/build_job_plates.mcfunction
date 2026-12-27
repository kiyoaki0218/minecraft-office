# Step 4-4: 業務クエスト用プレート設置 (heavy_weighted_pressure_plate)
# 実行方法: /function corp_campus:build_job_plates
setblock 73 65 -27 minecraft:heavy_weighted_pressure_plate
setblock 44 65 -22 minecraft:heavy_weighted_pressure_plate
setblock 70 65 -10 minecraft:heavy_weighted_pressure_plate
setblock 85 65 -12 minecraft:heavy_weighted_pressure_plate
setblock 85 72 -12 minecraft:heavy_weighted_pressure_plate
setblock -12 65 61 minecraft:heavy_weighted_pressure_plate
setblock 44 65 18 minecraft:heavy_weighted_pressure_plate
setblock 45 72 -3 minecraft:heavy_weighted_pressure_plate
setblock 20 57 50 minecraft:heavy_weighted_pressure_plate
tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-4 業務クエスト用プレート9個を設置しました（/function corp_campus:jobs で案内）。","color":"green"}]
