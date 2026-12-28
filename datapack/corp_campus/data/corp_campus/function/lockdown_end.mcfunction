# Step 4-6: 非常事態ロックダウン解除 (time_apply でフェーズが9以外へ戻った時)
scoreboard players set #global cc_lockdown 0
scoreboard players set #siren cc_lockdown 0
scoreboard players set #global cc_alert 0

# 防火シャッターを自動ドアへ戻す
execute if block 40 65 11 minecraft:iron_bars run fill 40 65 11 40 67 13 minecraft:light_blue_stained_glass
execute if block 45 65 8 minecraft:iron_bars run fill 45 65 8 47 67 8 minecraft:light_blue_stained_glass

# 照明マーカーを通常の sea_lantern に戻す（直後に各時間帯の照明関数が適用される）
execute as @e[type=minecraft:marker,tag=cc_light] at @s run setblock ~ ~ ~ minecraft:sea_lantern

execute as @a at @s run playsound corp_campus:voice.alert_off master @s ~ ~ ~ 1 1.0
title @a title [{"text":"ロックダウン解除","color":"green","bold":true}]
title @a subtitle [{"text":"通常の時間帯運用に戻ります","color":"green"}]
