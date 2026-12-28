# Step 4-5: B棟メインEVシャフト延伸 (3F〜15F) + 全17停 (Y=48..152) の elevator_block 設置
# 参照: docs/corporate_campus_resolution_spec.md 課題1・2 / docs/phase4_layout_plan.md Step 4-5
# 実行方法: /function corp_campus:build_elevator（全建築関数のあと）
# シャフト: X43..46, Z21..24（内部 X44..45, Z22..23）/ 出入口は西壁 X=43, Z22..23
# 方角: 北=-Z / 南=+Z / 西=-X / 東=+X

# --- 1. B2F〜2F: 既存シャフトに elevator_block を設置 (44, Y, 22) ---
setblock 44 48 22 corp_campus:elevator_block
fill 44 56 22 45 56 23 minecraft:polished_diorite
setblock 44 56 22 corp_campus:elevator_block
setblock 44 64 22 corp_campus:elevator_block
setblock 44 71 22 corp_campus:elevator_block

# --- 3F (Y=78) EVシャフト + 停車ブロック ---
fill 44 78 22 45 78 23 minecraft:smooth_stone_slab
fill 43 79 21 46 82 21 minecraft:gray_concrete
fill 43 79 24 46 82 24 minecraft:gray_concrete
fill 46 79 21 46 82 24 minecraft:gray_concrete
fill 43 79 21 43 82 24 minecraft:gray_concrete
fill 44 79 22 45 82 23 minecraft:air
fill 43 79 22 43 81 23 minecraft:air
setblock 44 78 22 corp_campus:elevator_block

# --- 4F (Y=85) EVシャフト + 停車ブロック ---
fill 44 85 22 45 85 23 minecraft:smooth_stone_slab
fill 43 86 21 46 89 21 minecraft:gray_concrete
fill 43 86 24 46 89 24 minecraft:gray_concrete
fill 46 86 21 46 89 24 minecraft:gray_concrete
fill 43 86 21 43 89 24 minecraft:gray_concrete
fill 44 86 22 45 89 23 minecraft:air
fill 43 86 22 43 88 23 minecraft:air
setblock 44 85 22 corp_campus:elevator_block

# --- 5F (Y=92) EVシャフト + 停車ブロック ---
fill 44 92 22 45 92 23 minecraft:smooth_stone_slab
fill 43 93 21 46 96 21 minecraft:gray_concrete
fill 43 93 24 46 96 24 minecraft:gray_concrete
fill 46 93 21 46 96 24 minecraft:gray_concrete
fill 43 93 21 43 96 24 minecraft:gray_concrete
fill 44 93 22 45 96 23 minecraft:air
fill 43 93 22 43 95 23 minecraft:air
setblock 44 92 22 corp_campus:elevator_block

# --- 6F (Y=98) EVシャフト + 停車ブロック ---
fill 44 98 22 45 98 23 minecraft:smooth_stone_slab
fill 43 99 21 46 102 21 minecraft:gray_concrete
fill 43 99 24 46 102 24 minecraft:gray_concrete
fill 46 99 21 46 102 24 minecraft:gray_concrete
fill 43 99 21 43 102 24 minecraft:gray_concrete
fill 44 99 22 45 102 23 minecraft:air
fill 43 99 22 43 101 23 minecraft:air
setblock 44 98 22 corp_campus:elevator_block

# --- 7F (Y=104) EVシャフト + 停車ブロック ---
fill 44 104 22 45 104 23 minecraft:smooth_stone_slab
fill 43 105 21 46 108 21 minecraft:gray_concrete
fill 43 105 24 46 108 24 minecraft:gray_concrete
fill 46 105 21 46 108 24 minecraft:gray_concrete
fill 43 105 21 43 108 24 minecraft:gray_concrete
fill 44 105 22 45 108 23 minecraft:air
fill 43 105 22 43 107 23 minecraft:air
setblock 44 104 22 corp_campus:elevator_block

# --- 8F (Y=110) EVシャフト + 停車ブロック ---
fill 44 110 22 45 110 23 minecraft:smooth_stone_slab
fill 43 111 21 46 114 21 minecraft:gray_concrete
fill 43 111 24 46 114 24 minecraft:gray_concrete
fill 46 111 21 46 114 24 minecraft:gray_concrete
fill 43 111 21 43 114 24 minecraft:gray_concrete
fill 44 111 22 45 114 23 minecraft:air
fill 43 111 22 43 113 23 minecraft:air
setblock 44 110 22 corp_campus:elevator_block

# --- 9F (Y=116) EVシャフト + 停車ブロック ---
fill 44 116 22 45 116 23 minecraft:smooth_stone_slab
fill 43 117 21 46 120 21 minecraft:gray_concrete
fill 43 117 24 46 120 24 minecraft:gray_concrete
fill 46 117 21 46 120 24 minecraft:gray_concrete
fill 43 117 21 43 120 24 minecraft:gray_concrete
fill 44 117 22 45 120 23 minecraft:air
fill 43 117 22 43 119 23 minecraft:air
setblock 44 116 22 corp_campus:elevator_block

# --- 10F (Y=122) EVシャフト + 停車ブロック ---
fill 44 122 22 45 122 23 minecraft:smooth_stone_slab
fill 43 123 21 46 126 21 minecraft:gray_concrete
fill 43 123 24 46 126 24 minecraft:gray_concrete
fill 46 123 21 46 126 24 minecraft:gray_concrete
fill 43 123 21 43 126 24 minecraft:gray_concrete
fill 44 123 22 45 126 23 minecraft:air
fill 43 123 22 43 125 23 minecraft:air
setblock 44 122 22 corp_campus:elevator_block

# --- 11F (Y=128) EVシャフト + 停車ブロック ---
fill 44 128 22 45 128 23 minecraft:smooth_stone_slab
fill 43 129 21 46 132 21 minecraft:gray_concrete
fill 43 129 24 46 132 24 minecraft:gray_concrete
fill 46 129 21 46 132 24 minecraft:gray_concrete
fill 43 129 21 43 132 24 minecraft:gray_concrete
fill 44 129 22 45 132 23 minecraft:air
fill 43 129 22 43 131 23 minecraft:air
setblock 44 128 22 corp_campus:elevator_block

# --- 12F (Y=134) EVシャフト + 停車ブロック ---
fill 44 134 22 45 134 23 minecraft:smooth_stone_slab
fill 43 135 21 46 138 21 minecraft:gray_concrete
fill 43 135 24 46 138 24 minecraft:gray_concrete
fill 46 135 21 46 138 24 minecraft:gray_concrete
fill 43 135 21 43 138 24 minecraft:gray_concrete
fill 44 135 22 45 138 23 minecraft:air
fill 43 135 22 43 137 23 minecraft:air
setblock 44 134 22 corp_campus:elevator_block

# --- 13F (Y=140) EVシャフト + 停車ブロック ---
fill 44 140 22 45 140 23 minecraft:smooth_stone_slab
fill 43 141 21 46 144 21 minecraft:gray_concrete
fill 43 141 24 46 144 24 minecraft:gray_concrete
fill 46 141 21 46 144 24 minecraft:gray_concrete
fill 43 141 21 43 144 24 minecraft:gray_concrete
fill 44 141 22 45 144 23 minecraft:air
fill 43 141 22 43 143 23 minecraft:air
setblock 44 140 22 corp_campus:elevator_block

# --- 14F (Y=146) EVシャフト + 停車ブロック ---
fill 44 146 22 45 146 23 minecraft:smooth_stone_slab
fill 43 147 21 46 150 21 minecraft:gray_concrete
fill 43 147 24 46 150 24 minecraft:gray_concrete
fill 46 147 21 46 150 24 minecraft:gray_concrete
fill 43 147 21 43 150 24 minecraft:gray_concrete
fill 44 147 22 45 150 23 minecraft:air
fill 43 147 22 43 149 23 minecraft:air
setblock 44 146 22 corp_campus:elevator_block

# --- 15F (Y=152) EVシャフト + 停車ブロック ---
fill 44 152 22 45 152 23 minecraft:smooth_stone_slab
fill 43 153 21 46 157 21 minecraft:gray_concrete
fill 43 153 24 46 157 24 minecraft:gray_concrete
fill 46 153 21 46 157 24 minecraft:gray_concrete
fill 43 153 21 43 157 24 minecraft:gray_concrete
fill 44 153 22 45 157 23 minecraft:air
fill 43 153 22 43 155 23 minecraft:air
setblock 44 152 22 corp_campus:elevator_block

