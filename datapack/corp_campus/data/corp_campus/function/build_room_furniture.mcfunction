# Step 4-8: ホテル代表客室の標準家具 (TV・社内端末・メニュー看板)
# 対象: 501 / 601 / 610 (北西スイート) / 611 (南西スイート) / 612 (中央西スイート)
# TV: black_concrete 画面 + smooth_quartz 枠 (3幅×3高) / 端末: lectern / メニュー: oak_wall_sign
# 実行方法: /function corp_campus:build_room_furniture

# --- 客室 501 (5F) ---
fill 46 93 -31 48 93 -31 minecraft:smooth_quartz
fill 46 94 -31 48 94 -31 minecraft:black_concrete
fill 46 95 -31 48 95 -31 minecraft:smooth_quartz
setblock 49 93 -31 minecraft:lectern[facing=south]
setblock 52 95 -29 minecraft:oak_wall_sign[facing=west]
data merge block 52 95 -29 {front_text:{messages:['{"text":"[5F] ROOM SERVICE","color":"gold","bold":true}','{"text":"ご宿泊ありがとうございます","color":"yellow"}','{"text":"朝食 7:00-10:00 / 内線 501"}','{"text":"権限: HOTEL GUEST"}'],color:"black",has_glowing_text:0b}}
# --- 客室 601 (6F) ---
fill 58 99 -31 60 99 -31 minecraft:smooth_quartz
fill 58 100 -31 60 100 -31 minecraft:black_concrete
fill 58 101 -31 60 101 -31 minecraft:smooth_quartz
setblock 61 99 -31 minecraft:lectern[facing=south]
setblock 63 101 -29 minecraft:oak_wall_sign[facing=west]
data merge block 63 101 -29 {front_text:{messages:['{"text":"[6F] ROOM SERVICE","color":"gold","bold":true}','{"text":"ご宿泊ありがとうございます","color":"yellow"}','{"text":"朝食 7:00-10:00 / 内線 601"}','{"text":"権限: HOTEL GUEST"}'],color:"black",has_glowing_text:0b}}
# --- 客室 610 (6F) ---
fill 46 99 -31 48 99 -31 minecraft:smooth_quartz
fill 46 100 -31 48 100 -31 minecraft:black_concrete
fill 46 101 -31 48 101 -31 minecraft:smooth_quartz
setblock 49 99 -31 minecraft:lectern[facing=south]
setblock 52 101 -29 minecraft:oak_wall_sign[facing=west]
data merge block 52 101 -29 {front_text:{messages:['{"text":"[6F] ROOM SERVICE","color":"gold","bold":true}','{"text":"ご宿泊ありがとうございます","color":"yellow"}','{"text":"朝食 7:00-10:00 / 内線 610"}','{"text":"権限: HOTEL GUEST"}'],color:"black",has_glowing_text:0b}}
# --- 客室 611 (6F) ---
fill 46 99 31 48 99 31 minecraft:smooth_quartz
fill 46 100 31 48 100 31 minecraft:black_concrete
fill 46 101 31 48 101 31 minecraft:smooth_quartz
setblock 50 99 31 minecraft:lectern[facing=north]
setblock 53 101 29 minecraft:oak_wall_sign[facing=west]
data merge block 53 101 29 {front_text:{messages:['{"text":"[6F] ROOM SERVICE","color":"gold","bold":true}','{"text":"ご宿泊ありがとうございます","color":"yellow"}','{"text":"朝食 7:00-10:00 / 内線 611"}','{"text":"権限: HOTEL GUEST"}'],color:"black",has_glowing_text:0b}}
# --- 客室 612 (6F) ---
fill 49 99 -19 51 99 -19 minecraft:smooth_quartz
fill 49 100 -19 51 100 -19 minecraft:black_concrete
fill 49 101 -19 51 101 -19 minecraft:smooth_quartz
setblock 52 99 -19 minecraft:lectern[facing=south]
setblock 55 101 -10 minecraft:oak_wall_sign[facing=west]
data merge block 55 101 -10 {front_text:{messages:['{"text":"[6F] ROOM SERVICE","color":"gold","bold":true}','{"text":"ご宿泊ありがとうございます","color":"yellow"}','{"text":"朝食 7:00-10:00 / 内線 612"}','{"text":"権限: HOTEL GUEST"}'],color:"black",has_glowing_text:0b}}
tellraw @a [{"text":"[CorpCampus] ","color":"gold","bold":true},{"text":"Step 4-8 ホテル代表客室5室の家具 (TV・端末・メニュー看板) を設置しました。","color":"green"}]
