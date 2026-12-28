# Step 4-6: 朝・夜・非常時に全照明を点灯 (sea_lantern に戻す)
# 対象: cc_light マーカー全 796 灯 (hallway / hallway_deep / office / emergency)
execute as @e[type=minecraft:marker,tag=cc_light] at @s run setblock ~ ~ ~ minecraft:sea_lantern
