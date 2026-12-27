# Step 4-4: 非常事態 (9) — 全棟警戒モード (自動では進まない)
scoreboard players set #global cc_alert 2
time set 18000
function corp_campus:time_lights_full
playsound minecraft:block.note_block.bass master @a ~ ~ ~ 1 0.5
title @a title [{"text":"非常事態 (cc_time_phase=9)","color":"red","bold":true}]
title @a subtitle [{"text":"全棟警戒モード — 解除は /function corp_campus:time_set_0 など","color":"red"}]
