# Step 4-8: 主要ゾーンの看板 (確定フォーマット: [フロア] ゾーン名 / 権限: ○○以上)
# 実行方法: /function corp_campus:build_signs
# 看板は oak_wall_sign。front_text に4行のテキストを data merge で設定する。
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X

setblock 45 68 -4 minecraft:oak_wall_sign[facing=south]
data merge block 45 68 -4 {front_text:{messages:['{"text":"[1F] 厨房②","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 57 68 -4 minecraft:oak_wall_sign[facing=south]
data merge block 57 68 -4 {front_text:{messages:['{"text":"[1F] 厨房③","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 70 68 -4 minecraft:oak_wall_sign[facing=south]
data merge block 70 68 -4 {front_text:{messages:['{"text":"[1F] カフェ＆ベーカリー","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 68 -11 minecraft:oak_wall_sign[facing=west]
data merge block 82 68 -11 {front_text:{messages:['{"text":"[1F] 倉庫","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 68 68 5 minecraft:oak_wall_sign[facing=west]
data merge block 68 68 5 {front_text:{messages:['{"text":"[1F] 売店・ドラッグストア","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 68 68 17 minecraft:oak_wall_sign[facing=west]
data merge block 68 68 17 {front_text:{messages:['{"text":"[1F] 書店・雑貨","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 47 68 26 minecraft:oak_wall_sign[facing=north]
data merge block 47 68 26 {front_text:{messages:['{"text":"[1F] 配送・荷捌きセンター","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 62 68 26 minecraft:oak_wall_sign[facing=north]
data merge block 62 68 26 {front_text:{messages:['{"text":"[1F] 売店バックヤード","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 78 68 26 minecraft:oak_wall_sign[facing=north]
data merge block 78 68 26 {front_text:{messages:['{"text":"[1F] 書店倉庫・事務所","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 68 -23 minecraft:oak_wall_sign[facing=west]
data merge block 82 68 -23 {front_text:{messages:['{"text":"[1F] 階段室 STAIRWELL","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 47 75 -4 minecraft:oak_wall_sign[facing=south]
data merge block 47 75 -4 {front_text:{messages:['{"text":"[2F] 医務室","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 61 75 -4 minecraft:oak_wall_sign[facing=south]
data merge block 61 75 -4 {front_text:{messages:['{"text":"[2F] 書店・雑貨 2F","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 72 75 -4 minecraft:oak_wall_sign[facing=south]
data merge block 72 75 -4 {front_text:{messages:['{"text":"[2F] カフェ 2F","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 75 -11 minecraft:oak_wall_sign[facing=west]
data merge block 82 75 -11 {front_text:{messages:['{"text":"[2F] 倉庫・清掃控室","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 68 75 5 minecraft:oak_wall_sign[facing=west]
data merge block 68 75 5 {front_text:{messages:['{"text":"[2F] ATM＆両替所","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 68 75 17 minecraft:oak_wall_sign[facing=west]
data merge block 68 75 17 {front_text:{messages:['{"text":"[2F] クリーニング受付","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 47 75 26 minecraft:oak_wall_sign[facing=north]
data merge block 47 75 26 {front_text:{messages:['{"text":"[2F] 従業員休憩室","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 62 75 26 minecraft:oak_wall_sign[facing=north]
data merge block 62 75 26 {front_text:{messages:['{"text":"[2F] 印刷・コピー室","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 78 75 26 minecraft:oak_wall_sign[facing=north]
data merge block 78 75 26 {front_text:{messages:['{"text":"[2F] クリーニング倉庫","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 46 83 -24 minecraft:oak_wall_sign[facing=south]
data merge block 46 83 -24 {front_text:{messages:['{"text":"[3F] ランドリー","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 59 83 -24 minecraft:oak_wall_sign[facing=south]
data merge block 59 83 -24 {front_text:{messages:['{"text":"[3F] リネン室","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 71 83 -24 minecraft:oak_wall_sign[facing=south]
data merge block 71 83 -24 {front_text:{messages:['{"text":"[3F] 備蓄・清掃庫","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 46 83 24 minecraft:oak_wall_sign[facing=north]
data merge block 46 83 24 {front_text:{messages:['{"text":"[3F] ラウンジ","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 59 83 24 minecraft:oak_wall_sign[facing=north]
data merge block 59 83 24 {front_text:{messages:['{"text":"[3F] 自販機コーナー","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 71 83 24 minecraft:oak_wall_sign[facing=north]
data merge block 71 83 24 {front_text:{messages:['{"text":"[3F] トイレ","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 44 83 0 minecraft:oak_wall_sign[facing=west]
data merge block 44 83 0 {front_text:{messages:['{"text":"[3F] フィットネスジム","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 79 83 0 minecraft:oak_wall_sign[facing=east]
data merge block 79 83 0 {front_text:{messages:['{"text":"[3F] ジム・更衣室","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 46 90 -24 minecraft:oak_wall_sign[facing=south]
data merge block 46 90 -24 {front_text:{messages:['{"text":"[4F] シャワー室","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 59 90 -24 minecraft:oak_wall_sign[facing=south]
data merge block 59 90 -24 {front_text:{messages:['{"text":"[4F] ランドリー","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 71 90 -24 minecraft:oak_wall_sign[facing=south]
data merge block 71 90 -24 {front_text:{messages:['{"text":"[4F] リネン室","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 46 90 24 minecraft:oak_wall_sign[facing=north]
data merge block 46 90 24 {front_text:{messages:['{"text":"[4F] ラウンジ","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 59 90 24 minecraft:oak_wall_sign[facing=north]
data merge block 59 90 24 {front_text:{messages:['{"text":"[4F] 共用キッチン","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 71 90 24 minecraft:oak_wall_sign[facing=north]
data merge block 71 90 24 {front_text:{messages:['{"text":"[4F] 倉庫","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 44 90 0 minecraft:oak_wall_sign[facing=west]
data merge block 44 90 0 {front_text:{messages:['{"text":"[4F] 社員レジデンス","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 79 90 0 minecraft:oak_wall_sign[facing=east]
data merge block 79 90 0 {front_text:{messages:['{"text":"[4F] 社員個室","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 63 95 -11 minecraft:oak_wall_sign[facing=south]
data merge block 63 95 -11 {front_text:{messages:['{"text":"[5F] HOTEL FRONT","color":"gold","bold":true}','{"text":"権限: GUEST KEY CHECK-IN","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 44 96 0 minecraft:oak_wall_sign[facing=west]
data merge block 44 96 0 {front_text:{messages:['{"text":"[5F] HOTEL FRONT","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 79 96 0 minecraft:oak_wall_sign[facing=east]
data merge block 79 96 0 {front_text:{messages:['{"text":"[5F] 客室 501-506","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 96 -23 minecraft:oak_wall_sign[facing=west]
data merge block 82 96 -23 {front_text:{messages:['{"text":"[5F] 階段室 STAIRWELL","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 101 -29 minecraft:oak_wall_sign[facing=west]
data merge block 82 101 -29 {front_text:{messages:['{"text":"[6F] HOTEL GUEST ROOMS","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 107 -24 minecraft:oak_wall_sign[facing=west]
data merge block 82 107 -24 {front_text:{messages:['{"text":"[7F] HOTEL GUEST ROOMS","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 113 -29 minecraft:oak_wall_sign[facing=west]
data merge block 82 113 -29 {front_text:{messages:['{"text":"[8F] HOTEL GUEST ROOMS","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 119 -24 minecraft:oak_wall_sign[facing=west]
data merge block 82 119 -24 {front_text:{messages:['{"text":"[9F] HOTEL GUEST ROOMS","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 125 -29 minecraft:oak_wall_sign[facing=west]
data merge block 82 125 -29 {front_text:{messages:['{"text":"[10F] HOTEL GUEST ROOMS","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 131 -24 minecraft:oak_wall_sign[facing=west]
data merge block 82 131 -24 {front_text:{messages:['{"text":"[11F] HOTEL GUEST ROOMS","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 137 -29 minecraft:oak_wall_sign[facing=west]
data merge block 82 137 -29 {front_text:{messages:['{"text":"[12F] HOTEL GUEST ROOMS","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 82 143 -24 minecraft:oak_wall_sign[facing=west]
data merge block 82 143 -24 {front_text:{messages:['{"text":"[13F] HOTEL GUEST ROOMS","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 46 150 -24 minecraft:oak_wall_sign[facing=south]
data merge block 46 150 -24 {front_text:{messages:['{"text":"[14F] スパ受付","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 58 150 -24 minecraft:oak_wall_sign[facing=south]
data merge block 58 150 -24 {front_text:{messages:['{"text":"[14F] 脱衣所A","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 71 150 -24 minecraft:oak_wall_sign[facing=south]
data merge block 71 150 -24 {front_text:{messages:['{"text":"[14F] 脱衣所B","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 47 150 24 minecraft:oak_wall_sign[facing=north]
data merge block 47 150 24 {front_text:{messages:['{"text":"[14F] 休憩ラウンジ","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 60 150 24 minecraft:oak_wall_sign[facing=north]
data merge block 60 150 24 {front_text:{messages:['{"text":"[14F] 水風呂・シャワー","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 72 150 24 minecraft:oak_wall_sign[facing=north]
data merge block 72 150 24 {front_text:{messages:['{"text":"[14F] 展望ラウンジ","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 44 150 0 minecraft:oak_wall_sign[facing=west]
data merge block 44 150 0 {front_text:{messages:['{"text":"[14F] 大浴場・サウナ","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 79 150 0 minecraft:oak_wall_sign[facing=east]
data merge block 79 150 0 {front_text:{messages:['{"text":"[14F] リラクゼーション","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 46 156 -24 minecraft:oak_wall_sign[facing=south]
data merge block 46 156 -24 {front_text:{messages:['{"text":"[15F] レストラン厨房","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 58 156 -24 minecraft:oak_wall_sign[facing=south]
data merge block 58 156 -24 {front_text:{messages:['{"text":"[15F] VIP個室","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 71 156 -24 minecraft:oak_wall_sign[facing=south]
data merge block 71 156 -24 {front_text:{messages:['{"text":"[15F] バーラウンジ","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 47 156 24 minecraft:oak_wall_sign[facing=north]
data merge block 47 156 24 {front_text:{messages:['{"text":"[15F] 待合ラウンジ","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 60 156 24 minecraft:oak_wall_sign[facing=north]
data merge block 60 156 24 {front_text:{messages:['{"text":"[15F] 個室ダイニング","color":"gold","bold":true}','{"text":"権限: HOTEL GUEST以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 72 156 24 minecraft:oak_wall_sign[facing=north]
data merge block 72 156 24 {front_text:{messages:['{"text":"[15F] バックヤード","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 58 156 -21 minecraft:oak_wall_sign[facing=north]
data merge block 58 156 -21 {front_text:{messages:['{"text":"[15F] 展望レストラン","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 58 156 21 minecraft:oak_wall_sign[facing=south]
data merge block 58 156 21 {front_text:{messages:['{"text":"[15F] 展望レストラン","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 44 156 0 minecraft:oak_wall_sign[facing=west]
data merge block 44 156 0 {front_text:{messages:['{"text":"[15F] 展望レストラン","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 79 156 0 minecraft:oak_wall_sign[facing=east]
data merge block 79 156 0 {front_text:{messages:['{"text":"[15F] 展望レストラン","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -2 68 44 minecraft:oak_wall_sign[facing=north]
data merge block -2 68 44 {front_text:{messages:['{"text":"[1F] 総合防災センター受付","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -13 68 68 minecraft:oak_wall_sign[facing=south]
data merge block -13 68 68 {front_text:{messages:['{"text":"[1F] 警備詰所","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -2 68 68 minecraft:oak_wall_sign[facing=south]
data merge block -2 68 68 {front_text:{messages:['{"text":"[1F] 更衣室","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 8 68 68 minecraft:oak_wall_sign[facing=south]
data merge block 8 68 68 {front_text:{messages:['{"text":"[1F] 法務・内部監査分室","color":"gold","bold":true}','{"text":"権限: EXECUTIVE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 20 68 65 minecraft:oak_wall_sign[facing=east]
data merge block 20 68 65 {front_text:{messages:['{"text":"[1F] 階段室 STAIRWELL","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -21 68 66 minecraft:oak_wall_sign[facing=north]
data merge block -21 68 66 {front_text:{messages:['{"text":"[1F] 脱出サイロ","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -11 75 44 minecraft:oak_wall_sign[facing=north]
data merge block -11 75 44 {front_text:{messages:['{"text":"[2F] 防災指令室","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 8 75 44 minecraft:oak_wall_sign[facing=north]
data merge block 8 75 44 {front_text:{messages:['{"text":"[2F] 会議室","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -11 75 68 minecraft:oak_wall_sign[facing=south]
data merge block -11 75 68 {front_text:{messages:['{"text":"[2F] 防災本部事務室","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 6 75 68 minecraft:oak_wall_sign[facing=south]
data merge block 6 75 68 {front_text:{messages:['{"text":"[2F] 内部監査室","color":"gold","bold":true}','{"text":"権限: EXECUTIVE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 20 75 57 minecraft:oak_wall_sign[facing=east]
data merge block 20 75 57 {front_text:{messages:['{"text":"[2F] 階段室 STAIRWELL","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -11 82 44 minecraft:oak_wall_sign[facing=north]
data merge block -11 82 44 {front_text:{messages:['{"text":"[3F] 防災備蓄倉庫","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 8 82 44 minecraft:oak_wall_sign[facing=north]
data merge block 8 82 44 {front_text:{messages:['{"text":"[3F] 研修・訓練室","color":"gold","bold":true}','{"text":"権限: EMPLOYEE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -11 82 68 minecraft:oak_wall_sign[facing=south]
data merge block -11 82 68 {front_text:{messages:['{"text":"[3F] 資機材庫","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 6 82 68 minecraft:oak_wall_sign[facing=south]
data merge block 6 82 68 {front_text:{messages:['{"text":"[3F] 機械室","color":"gold","bold":true}','{"text":"権限: SERVICE以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 20 82 65 minecraft:oak_wall_sign[facing=east]
data merge block 20 82 65 {front_text:{messages:['{"text":"[3F] 階段室 STAIRWELL","color":"gold","bold":true}','{"text":"権限: なし","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -19 59 60 minecraft:oak_wall_sign[facing=north]
data merge block -19 59 60 {front_text:{messages:['{"text":"[B1F] 留置管理室","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -10 59 60 minecraft:oak_wall_sign[facing=north]
data merge block -10 59 60 {front_text:{messages:['{"text":"[B1F] 証拠品検査室","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -2 59 60 minecraft:oak_wall_sign[facing=north]
data merge block -2 59 60 {front_text:{messages:['{"text":"[B1F] 職員休憩室","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 6 59 60 minecraft:oak_wall_sign[facing=north]
data merge block 6 59 60 {front_text:{messages:['{"text":"[B1F] 会議室","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 13 59 60 minecraft:oak_wall_sign[facing=north]
data merge block 13 59 60 {front_text:{messages:['{"text":"[B1F] 通信設備室","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 20 59 60 minecraft:oak_wall_sign[facing=north]
data merge block 20 59 60 {front_text:{messages:['{"text":"[B1F] 防災備蓄庫A","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 7 59 47 minecraft:oak_wall_sign[facing=west]
data merge block 7 59 47 {front_text:{messages:['{"text":"[B1F] セキュリティ司令室","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -19 51 44 minecraft:oak_wall_sign[facing=north]
data merge block -19 51 44 {front_text:{messages:['{"text":"[B2F] 集団房G1","color":"gold","bold":true}','{"text":"権限: SECURITY ONLY","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -11 51 44 minecraft:oak_wall_sign[facing=north]
data merge block -11 51 44 {front_text:{messages:['{"text":"[B2F] 独房B CELL BLOCK","color":"gold","bold":true}','{"text":"権限: SECURITY ONLY","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -5 51 44 minecraft:oak_wall_sign[facing=north]
data merge block -5 51 44 {front_text:{messages:['{"text":"[B2F] 独房C CELL BLOCK","color":"gold","bold":true}','{"text":"権限: SECURITY ONLY","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 1 51 44 minecraft:oak_wall_sign[facing=north]
data merge block 1 51 44 {front_text:{messages:['{"text":"[B2F] 独房D CELL BLOCK","color":"gold","bold":true}','{"text":"権限: SECURITY ONLY","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -21 51 60 minecraft:oak_wall_sign[facing=north]
data merge block -21 51 60 {front_text:{messages:['{"text":"[B2F] 保安前室","color":"gold","bold":true}','{"text":"権限: SECURITY ONLY","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -13 51 60 minecraft:oak_wall_sign[facing=north]
data merge block -13 51 60 {front_text:{messages:['{"text":"[B2F] 証拠保管庫 EV-01","color":"gold","bold":true}','{"text":"権限: SECURITY ONLY","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock -4 51 60 minecraft:oak_wall_sign[facing=north]
data merge block -4 51 60 {front_text:{messages:['{"text":"[B2F] 独房E CELL BLOCK","color":"gold","bold":true}','{"text":"権限: SECURITY ONLY","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 3 51 60 minecraft:oak_wall_sign[facing=north]
data merge block 3 51 60 {front_text:{messages:['{"text":"[B2F] 機械室","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 11 51 60 minecraft:oak_wall_sign[facing=north]
data merge block 11 51 60 {front_text:{messages:['{"text":"[B2F] 予備房","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
setblock 20 51 60 minecraft:oak_wall_sign[facing=north]
data merge block 20 51 60 {front_text:{messages:['{"text":"[B2F] 予備倉庫","color":"gold","bold":true}','{"text":"権限: SECURITY以上","color":"yellow"}','{"text":""}','{"text":""}'],color:"black",has_glowing_text:0b}}
tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-8 主要ゾーンの看板 98 枚を設置しました。","color":"green"}]
