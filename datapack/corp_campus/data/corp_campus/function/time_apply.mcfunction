# Step 4-4: cc_time_phase に応じて時刻・照明・演出を切り替える
execute if score #global cc_time_phase matches 0 run function corp_campus:time_phase_0
execute if score #global cc_time_phase matches 1 run function corp_campus:time_phase_1
execute if score #global cc_time_phase matches 2 run function corp_campus:time_phase_2
execute if score #global cc_time_phase matches 3 run function corp_campus:time_phase_3
execute if score #global cc_time_phase matches 9 run function corp_campus:time_phase_9
