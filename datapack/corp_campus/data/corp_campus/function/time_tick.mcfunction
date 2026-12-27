# Step 4-4: 時間帯サイクル タイマー (1フェーズ = 6000tick = 5分、1周20分)
# タイマー値は #timer の cc_time_phase スコア、現在フェーズは #global cc_time_phase (0:朝/1:昼/2:夜/3:深夜/9:非常)
# 呼び出し: phase4_tick.mcfunction
execute if score #global cc_time_phase matches 0..3 run scoreboard players add #timer cc_time_phase 1
execute if score #timer cc_time_phase matches 6000.. run function corp_campus:time_advance
