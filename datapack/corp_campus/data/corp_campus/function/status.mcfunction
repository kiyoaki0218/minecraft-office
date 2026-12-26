# Step 2-1: 自分の状態をアクションバーで表示
# 実行方法: /function corp_campus:status
title @s actionbar [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"rank ","color":"gray"},{"score":{"name":"@s","objective":"cc_role"},"color":"aqua"},{"text":" / ","color":"dark_gray"},{"text":"CR ","color":"gray"},{"score":{"name":"@s","objective":"cc_credit"},"color":"yellow"},{"text":" / ","color":"dark_gray"},{"text":"jailed ","color":"gray"},{"score":{"name":"@s","objective":"cc_jailed"},"color":"red"}]
