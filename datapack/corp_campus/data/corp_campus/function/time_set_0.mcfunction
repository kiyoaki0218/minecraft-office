# Step 4-4: 時間帯を手動で 0 に設定して反映する
scoreboard players set #global cc_time_phase 0
scoreboard players set #timer cc_time_phase 0
function corp_campus:time_apply
