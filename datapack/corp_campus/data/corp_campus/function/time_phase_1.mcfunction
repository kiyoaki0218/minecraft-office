# Step 4-4: 昼 (1) — 商業ピーク・公共廊下は消灯で省エネ
time set 6000
function corp_campus:time_lights_dim
playsound minecraft:block.note_block.pling master @a ~ ~ ~ 1 1.5
title @a title [{"text":"昼 (12:00)","color":"gold","bold":true}]
title @a subtitle [{"text":"商業フロアがにぎわう時間帯 — 公共廊下の照明を消灯","color":"yellow"}]
