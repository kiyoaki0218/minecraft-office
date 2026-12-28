# Step 4-6: 非常事態ロックダウン開始 (time_set_9 / time_phase_9 から呼ぶ)
scoreboard players set #global cc_alert 2
scoreboard players set #global cc_lockdown 1
scoreboard players set #siren cc_lockdown 0
scoreboard players add #global cc_log_seq 1
time set 18000

# 自動ドアを防火シャッター (iron_bars) で封鎖
fill 40 65 11 40 67 13 minecraft:iron_bars
fill 45 65 8 47 67 8 minecraft:iron_bars

# ICゲートを壁ブロックで封鎖
fill 44 65 10 44 66 14 minecraft:polished_blackstone_wall
fill 49 65 11 49 66 13 minecraft:polished_blackstone_wall

# 鉄扉を閉鎖 (厨房・テスト客室・D棟連絡扉)
setblock 52 65 5 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false]
setblock 52 66 5 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false]
setblock 53 65 8 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
setblock 53 66 8 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
setblock 45 72 14 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false]
setblock 45 73 14 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false]
setblock 24 49 45 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false]
setblock 24 50 45 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false]
setblock 24 49 46 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false]
setblock 24 50 46 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false]
setblock 24 49 47 minecraft:iron_door[facing=west,half=lower,hinge=left,open=false]
setblock 24 50 47 minecraft:iron_door[facing=west,half=upper,hinge=left,open=false]

# D2独房・集団房・証拠庫と全ホテル客室扉を閉鎖
function corp_campus:d2_locks_close
function corp_campus:hotel_lockdown

# 全 cc_light マーカーを赤色警戒灯 (redstone_lamp lit) に切り替え
execute as @e[type=minecraft:marker,tag=cc_light] at @s run setblock ~ ~ ~ minecraft:redstone_lamp[lit=true]

execute as @a at @s run playsound corp_campus:voice.alert_on master @s ~ ~ ~ 1 0.8
title @a title [{"text":"非常事態（ロックダウン）","color":"red","bold":true}]
title @a subtitle [{"text":"全棟の扉・シャッターを閉鎖しました — 解除は /function corp_campus:time_set_0 など","color":"red"}]
