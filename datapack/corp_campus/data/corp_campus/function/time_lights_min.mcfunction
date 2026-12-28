# Step 4-6: 深夜に最小保安灯のみ (hallway / office を消灯、emergency は点灯維持)
# 対象: hallway 420 灯 / office 376 灯
execute as @e[type=minecraft:marker,tag=cc_light_hallway] at @s run setblock ~ ~ ~ minecraft:smooth_quartz
execute as @e[type=minecraft:marker,tag=cc_light_hallway_deep] at @s run setblock ~ ~ ~ minecraft:polished_deepslate
execute as @e[type=minecraft:marker,tag=cc_light_office] at @s run setblock ~ ~ ~ minecraft:smooth_quartz
