# Step 4-6: D2-LOCK-* マーカー再配置 (kill → summon)
# 対象: 独房A〜E / 集団房G1 / 証拠庫EV1 (合計 7)
kill @e[type=minecraft:marker,tag=cc_d2_lock]
summon minecraft:marker 15 49 49 {Tags:["cc_d2_lock","cc_d2_A"]}
summon minecraft:marker -11 49 45 {Tags:["cc_d2_lock","cc_d2_B"]}
summon minecraft:marker -5 49 45 {Tags:["cc_d2_lock","cc_d2_C"]}
summon minecraft:marker 1 49 45 {Tags:["cc_d2_lock","cc_d2_D"]}
summon minecraft:marker -4 49 61 {Tags:["cc_d2_lock","cc_d2_E"]}
summon minecraft:marker -19 49 45 {Tags:["cc_d2_lock","cc_d2_G1"]}
summon minecraft:marker -13 49 61 {Tags:["cc_d2_lock","cc_d2_EV1"]}
