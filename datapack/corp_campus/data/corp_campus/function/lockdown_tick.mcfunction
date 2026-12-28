# Step 4-6: ロックダウン中のサイレン (毎tick・20tickごとに pling)
# 呼び出し: phase4_tick.mcfunction
execute if score #global cc_lockdown matches 1 run scoreboard players add #siren cc_lockdown 1
execute if score #global cc_lockdown matches 1 if score #siren cc_lockdown matches 20.. run playsound minecraft:block.note_block.pling master @a ~ ~ ~ 1 0.7
execute if score #global cc_lockdown matches 1 if score #siren cc_lockdown matches 20.. run scoreboard players set #siren cc_lockdown 0
