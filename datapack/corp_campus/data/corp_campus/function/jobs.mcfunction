# Step 4-4: 業務クエストの案内をチャットに表示
tellraw @s [{"text":"=== 業務クエスト (cc_job_status) ===","color":"aqua","bold":true}]
tellraw @s [{"text":"受注には ICカード (Employee以上) をメインハンドに持ってプレートに乗る必要があります。","color":"white"}]
tellraw @s [{"text":"[1] 調理・配膳 (300 CR): 受注 (73,65,-27 カフェ) → 調理 (44,65,-22 厨房②) → 配膳 (70,65,-10 カフェ)","color":"green"}]
tellraw @s [{"text":"[2] 物流運搬 (350 CR): 受注 (85,65,-12 B棟1F倉庫) → 納品 (85,72,-12 B棟2F倉庫)","color":"green"}]
tellraw @s [{"text":"[3] 警備巡回 (400 CR): 受注 (-12,65,61 D棟1F警備詰所) → (44,65,18 B棟1F EVロビー) → (45,72,-3 B棟2F北廊下) → (20,57,50 D棟B1F監視室)","color":"green"}]
tellraw @s [{"text":"時間帯: 0:朝 / 1:昼 / 2:夜 / 3:深夜 / 9:非常事態。5分ごとに自動で進みます (/function corp_campus:time_set_0〜3,9 で手動切替)。","color":"yellow"}]
