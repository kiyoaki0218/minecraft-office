# Step 4-4: 業務クエスト3 チェックポイント2
tag @s remove cc_p_j3c
tag @s remove cc_j_new
execute if entity @s[scores={cc_job_status=3}] unless entity @s[tag=cc_j_step2] run tag @s add cc_j_new
execute if entity @s[tag=cc_j_new] run tag @s add cc_j_step2
execute if entity @s[tag=cc_j_new] run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.4
execute if entity @s[tag=cc_j_new] run title @s actionbar [{"text":"[業務] ","color":"aqua","bold":true},{"text":"巡回チェックポイント2 確認: 最後に D棟B1F 監視室 (20,57,50)","color":"green"}]
execute unless entity @s[tag=cc_j_new] if entity @s[tag=cc_j_step2] run title @s actionbar [{"text":"[業務] ","color":"aqua","bold":true},{"text":"このチェックポイントは確認済みです","color":"yellow"}]
execute unless entity @s[scores={cc_job_status=3}] unless entity @s[tag=cc_j_step2] run title @s actionbar [{"text":"[業務] ","color":"aqua","bold":true},{"text":"この業務は受注していません","color":"yellow"}]
tag @s remove cc_j_new
