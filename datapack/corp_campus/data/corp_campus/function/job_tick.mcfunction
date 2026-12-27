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
execute as @a[x=73,y=65,z=-27,dx=0,dy=0,dz=0,tag=cc_p_j1a] if block 73 65 -27 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j1a
execute as @a[x=44,y=65,z=-22,dx=0,dy=0,dz=0,tag=cc_p_j1b] if block 44 65 -22 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j1b
execute as @a[x=70,y=65,z=-10,dx=0,dy=0,dz=0,tag=cc_p_j1c] if block 70 65 -10 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j1c
execute as @a[x=85,y=65,z=-12,dx=0,dy=0,dz=0,tag=cc_p_j2a] if block 85 65 -12 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j2a
execute as @a[x=85,y=72,z=-12,dx=0,dy=0,dz=0,tag=cc_p_j2b] if block 85 72 -12 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j2b
execute as @a[x=-12,y=65,z=61,dx=0,dy=0,dz=0,tag=cc_p_j3a] if block -12 65 61 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j3a
execute as @a[x=44,y=65,z=18,dx=0,dy=0,dz=0,tag=cc_p_j3b] if block 44 65 18 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j3b
execute as @a[x=45,y=72,z=-3,dx=0,dy=0,dz=0,tag=cc_p_j3c] if block 45 72 -3 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j3c
execute as @a[x=20,y=57,z=50,dx=0,dy=0,dz=0,tag=cc_p_j3d] if block 20 57 50 minecraft:heavy_weighted_pressure_plate run function corp_campus:job_j3d
