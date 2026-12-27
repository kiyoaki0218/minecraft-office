# Step 4-4: 業務クエスト3 受注プレート
tag @s remove cc_p_j3a
tag @s remove cc_j_tmp
tag @s remove cc_j_new
execute if items entity @s weapon.mainhand minecraft:paper[minecraft:custom_data~{cc_card:true}] if entity @s[scores={cc_role=1..}] run tag @s add cc_j_tmp
execute unless entity @s[tag=cc_j_tmp] run playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.5
execute unless entity @s[tag=cc_j_tmp] run title @s actionbar [{"text":"[業務] ","color":"aqua","bold":true},{"text":"ICカード（Employee以上）をメインハンドに持ってください","color":"red"}]
execute if entity @s[tag=cc_j_tmp,scores={cc_job_status=1..}] run title @s actionbar [{"text":"[業務] ","color":"aqua","bold":true},{"text":"すでに業務を受注中です（完了してから受注してください）","color":"yellow"}]
execute if entity @s[tag=cc_j_tmp,scores={cc_job_status=0}] run tag @s add cc_j_new
execute if entity @s[tag=cc_j_new] run scoreboard players set @s cc_job_status 3
execute if entity @s[tag=cc_j_new] run tag @s remove cc_j_step1
execute if entity @s[tag=cc_j_new] run tag @s remove cc_j_step2
execute if entity @s[tag=cc_j_new] run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.6
execute if entity @s[tag=cc_j_new] run scoreboard players add #global cc_log_seq 1
execute if entity @s[tag=cc_j_new] run title @s actionbar [{"text":"[業務] ","color":"aqua","bold":true},{"text":"警備巡回 を受注: B棟1F EVロビー → B棟2F 北廊下 → D棟B1F 監視室 → 400 CR","color":"green"}]
tag @s remove cc_j_new
tag @s remove cc_j_tmp
