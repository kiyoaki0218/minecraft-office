# Step 4-4: 業務クエスト用プレートの踏み直し防止とトリガー
# 呼び出し: phase4_tick.mcfunction
execute as @a[tag=!cc_p_j1a] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run tag @s add cc_p_j1a
execute as @a[tag=!cc_p_j1b] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run tag @s add cc_p_j1b
execute as @a[tag=!cc_p_j1c] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run tag @s add cc_p_j1c
execute as @a[tag=!cc_p_j2a] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run tag @s add cc_p_j2a
execute as @a[tag=!cc_p_j2b] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run tag @s add cc_p_j2b
execute as @a[tag=!cc_p_j3a] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run tag @s add cc_p_j3a
execute as @a[tag=!cc_p_j3b] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run tag @s add cc_p_j3b
execute as @a[tag=!cc_p_j3c] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run tag @s add cc_p_j3c
execute as @a[tag=!cc_p_j3d] at @s unless block ~ ~ ~ minecraft:heavy_weighted_pressure_plate run tag @s add cc_p_j3d
execute as @a[tag=cc_p_j1a] at @s if block 73 65 -27 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j1a
execute as @a[tag=cc_p_j1b] at @s if block 44 65 -22 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j1b
execute as @a[tag=cc_p_j1c] at @s if block 70 65 -10 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j1c
execute as @a[tag=cc_p_j2a] at @s if block 85 65 -12 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j2a
execute as @a[tag=cc_p_j2b] at @s if block 85 72 -12 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j2b
execute as @a[tag=cc_p_j3a] at @s if block -12 65 61 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j3a
execute as @a[tag=cc_p_j3b] at @s if block 44 65 18 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j3b
execute as @a[tag=cc_p_j3c] at @s if block 45 72 -3 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j3c
execute as @a[tag=cc_p_j3d] at @s if block 20 57 50 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j3d
