package com.corpcampus.block;

import com.corpcampus.CorpCampusMod;
import com.corpcampus.client.CorpCampusClient;
import net.minecraft.core.BlockPos;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResult;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.state.BlockBehaviour;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.phys.BlockHitResult;

import java.util.ArrayList;
import java.util.List;

/**
 * フロア選択UI付きエレベーターブロック (Step 4-5 改良版)
 * - 同一 X/Z 軸上にある他の corp_campus:elevator_block を自動検出 (全17停: Y=48..152)
 * - 右クリックで専用画面 (ElevatorScreen) を開き、任意の階へ1クリックで直行
 */
public class ElevatorBlock extends Block {
    private static final int MIN_Y = 32;
    private static final int MAX_Y = 270;

    public ElevatorBlock(BlockBehaviour.Properties properties) {
        super(properties);
    }

    @Override
    protected InteractionResult useWithoutItem(BlockState state, Level level, BlockPos pos,
                                               Player player, BlockHitResult hitResult) {
        return handleUse(level, pos);
    }

    @Override
    protected InteractionResult useItemOn(ItemStack stack, BlockState state, Level level, BlockPos pos,
                                          Player player, InteractionHand hand, BlockHitResult hitResult) {
        return handleUse(level, pos);
    }

    private InteractionResult handleUse(Level level, BlockPos pos) {
        if (level.isClientSide()) {
            CorpCampusClient.openElevatorScreen(level, pos);
        } else {
            level.playSound(null, pos, SoundEvents.UI_BUTTON_CLICK.value(), SoundSource.BLOCKS, 0.6f, 1.2f);
        }
        return InteractionResult.SUCCESS;
    }

    /** 同じ X/Z 軸にある elevator_block の Y を昇順で返す。 */
    public static List<Integer> collectFloors(Level level, BlockPos pos) {
        List<Integer> floors = new ArrayList<>();
        BlockPos.MutableBlockPos cursor = new BlockPos.MutableBlockPos(pos.getX(), MIN_Y, pos.getZ());
        for (int y = MIN_Y; y <= MAX_Y; y++) {
            cursor.setY(y);
            if (level.getBlockState(cursor).is(CorpCampusMod.ELEVATOR_BLOCK)) {
                floors.add(y);
            }
        }
        return floors;
    }

    public static String floorLabel(int y) {
        return switch (y) {
            case 40, 41 -> "B3F (Y=" + y + ")";
            case 48 -> "B2F (Y=48)";
            case 56 -> "B1F (Y=56)";
            case 64 -> "1F (Y=64)";
            case 71 -> "2F (Y=71)";
            case 78 -> "3F (Y=78)";
            case 85 -> "4F (Y=85)";
            case 92 -> "5F (Y=92)";
            case 98 -> "6F (Y=98)";
            case 104 -> "7F (Y=104)";
            case 110 -> "8F (Y=110)";
            case 116 -> "9F (Y=116)";
            case 122 -> "10F (Y=122)";
            case 128 -> "11F (Y=128)";
            case 134 -> "12F (Y=134)";
            case 140 -> "13F (Y=140)";
            case 146 -> "14F (Y=146)";
            case 152 -> "15F (Y=152)";
            default -> "Y=" + y;
        };
    }
}
