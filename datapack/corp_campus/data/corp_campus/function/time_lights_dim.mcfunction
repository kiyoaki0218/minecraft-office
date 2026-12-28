# Step 4-6: 昼の廊下減光 (cc_light マーカー方式・座標ハードコードなし)
# hallway: smooth_quartz / hallway_deep (D棟地下 y54/62): polished_deepslate
# office と emergency ロールは点灯維持
# 対象: hallway 420 灯 (うち hallway_deep 23 灯)
execute as @e[type=minecraft:marker,tag=cc_light_hallway] at @s run setblock ~ ~ ~ minecraft:smooth_quartz
execute as @e[type=minecraft:marker,tag=cc_light_hallway_deep] at @s run setblock ~ ~ ~ minecraft:polished_deepslate
