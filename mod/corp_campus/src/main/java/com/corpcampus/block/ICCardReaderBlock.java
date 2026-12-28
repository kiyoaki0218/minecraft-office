package com.corpcampus.block;

import net.minecraft.core.BlockPos;
import net.minecraft.core.Direction;
import net.minecraft.core.component.DataComponents;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.network.chat.Component;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.sounds.SoundEvents;
import net.minecraft.sounds.SoundSource;
import net.minecraft.util.RandomSource;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResult;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.component.CustomData;
import net.minecraft.world.level.BlockGetter;
import net.minecraft.world.level.Level;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.state.BlockBehaviour;
import net.minecraft.world.level.block.state.BlockState;
import net.minecraft.world.level.block.state.StateDefinition;
import net.minecraft.world.level.block.state.properties.BooleanProperty;
import net.minecraft.world.level.block.state.properties.IntegerProperty;
import net.minecraft.world.phys.BlockHitResult;

/**
 * ICカードリーダーブロック (Step 3-2)
 * - 必要ランク (0..6) を保持
 * - ICカード右クリックで認証判定 → 音再生・赤/緑状態切替・レッドストーン出力 (40tick自動復帰)
 * - スニーク＋空手右クリックで必要ランクを循環変更
 */
public class ICCardReaderBlock extends Block {
    public static final BooleanProperty AUTHORIZED = BooleanProperty.create("authorized");
    public static final IntegerProperty REQUIRED_ROLE = IntegerProperty.create("required_role", 0, 6);

    private static final int UNLOCK_DURATION_TICKS = 40;

    public ICCardReaderBlock(BlockBehaviour.Properties properties) {
        super(properties);
        this.registerDefaultState(this.stateDefinition.any()
                .setValue(AUTHORIZED, false)
                .setValue(REQUIRED_ROLE, 1));
    }

    @Override
    protected void createBlockStateDefinition(StateDefinition.Builder<Block, BlockState> builder) {
        builder.add(AUTHORIZED, REQUIRED_ROLE);
    }

    @Override
    protected InteractionResult useItemOn(ItemStack stack, BlockState state, Level level, BlockPos pos,
                                          Player player, InteractionHand hand, BlockHitResult hitResult) {
        if (level.isClientSide()) {
            return InteractionResult.SUCCESS;
        }

        // スニーク＋空手右クリックで必要ランクを変更
        if (player.isShiftKeyDown() && stack.isEmpty()) {
            int nextRole = (state.getValue(REQUIRED_ROLE) + 1) % 7;
            level.setBlock(pos, state.setValue(REQUIRED_ROLE, nextRole), Block.UPDATE_ALL);
            player.sendSystemMessage(
                    Component.literal("[CorpCampus] 必要ランクを " + nextRole + " に設定しました。"));
            level.playSound(null, pos, SoundEvents.UI_BUTTON_CLICK.value(), SoundSource.BLOCKS, 0.8f, 1.2f);
            return InteractionResult.SUCCESS;
        }

        // ICカード (custom_data に cc_card:true) の判定
        CustomData customData = stack.get(DataComponents.CUSTOM_DATA);
        if (customData == null) {
            return deny(level, pos, player, "ICカードをかざしてください。");
        }

        CompoundTag tag = customData.copyTag();
        if (!tag.getBooleanOr("cc_card", false)) {
            return deny(level, pos, player, "有効なICカードではありません。");
        }

        int cardRole = tag.getIntOr("role_level", -1);
        int requiredRole = state.getValue(REQUIRED_ROLE);

        if (cardRole >= requiredRole) {
            level.setBlock(pos, state.setValue(AUTHORIZED, true), Block.UPDATE_ALL);
            level.updateNeighborsAt(pos, this);
            level.scheduleTick(pos, this, UNLOCK_DURATION_TICKS);
            level.playSound(null, pos, SoundEvents.NOTE_BLOCK_PLING.value(), SoundSource.BLOCKS, 1.0f, 1.6f);
            player.sendSystemMessage(
                    Component.literal("[認証OK] ランク " + cardRole + " / 必要 " + requiredRole));
            return InteractionResult.SUCCESS;
        } else {
            return deny(level, pos, player, "[認証NG] ランク不足（所持 " + cardRole + " / 必要 " + requiredRole + "）");
        }
    }

    private InteractionResult deny(Level level, BlockPos pos, Player player, String message) {
        level.playSound(null, pos, SoundEvents.NOTE_BLOCK_BASS.value(), SoundSource.BLOCKS, 1.0f, 0.7f);
        player.sendSystemMessage(Component.literal(message));
        return InteractionResult.SUCCESS;
    }

    @Override
    protected void tick(BlockState state, ServerLevel level, BlockPos pos, RandomSource random) {
        if (state.getValue(AUTHORIZED)) {
            level.setBlock(pos, state.setValue(AUTHORIZED, false), Block.UPDATE_ALL);
            level.updateNeighborsAt(pos, this);
        }
    }

    @Override
    protected boolean isSignalSource(BlockState state) {
        return true;
    }

    @Override
    protected int getSignal(BlockState state, BlockGetter level, BlockPos pos, Direction direction) {
        return state.getValue(AUTHORIZED) ? 15 : 0;
    }
}
