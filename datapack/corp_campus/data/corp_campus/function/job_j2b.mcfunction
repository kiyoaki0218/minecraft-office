# Step 4-4: 業務クエスト2 完了 (報酬 350 CR)
tag @s remove cc_p_j2b
tag @s remove cc_j_new
execute if entity @s[scores={cc_job_status=2}] run tag @s add cc_j_new
execute if entity @s[tag=cc_j_new] run scoreboard players add @s cc_credit 350
execute if entity @s[tag=cc_j_new] run scoreboard players set @s cc_job_status 0
execute if entity @s[tag=cc_j_new] run tag @s remove cc_j_step1
execute if entity @s[tag=cc_j_new] run tag @s remove cc_j_step2
execute if entity @s[tag=cc_j_new] run scoreboard players add #global cc_log_seq 1
execute if entity @s[tag=cc_j_new] run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 1 1.4
execute if entity @s[tag=cc_j_new] run title @s actionbar [{"text":"[業務] ","color":"aqua","bold":true},{"text":"物流運搬 完了 (+350 CR / 残高 ","color":"green"},{"score":{"name":"@s","objective":"cc_credit"},"color":"yellow"},{"text":" CR)","color":"green"}]
execute if entity @s[scores={cc_job_status=2}] unless entity @s[tag=cc_j_new] run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.6
execute if entity @s[scores={cc_job_status=2}] unless entity @s[tag=cc_j_new] run title @s actionbar [{"text":"[業務] ","color":"aqua","bold":true},{"text":"物流運搬を受注していません","color":"yellow"}]
execute unless entity @s[scores={cc_job_status=2}] unless entity @s[tag=cc_j_new] run title @s actionbar [{"text":"[業務] ","color":"aqua","bold":true},{"text":"この業務は受注していません","color":"yellow"}]
tag @s remove cc_j_new
