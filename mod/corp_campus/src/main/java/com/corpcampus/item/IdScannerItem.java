package com.corpcampus.item;

import com.corpcampus.CorpCampusMod;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResult;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.Level;

public class IdScannerItem extends Item {
    public IdScannerItem(Properties props) { super(props); }

    @Override
    public InteractionResult interactLivingEntity(ItemStack stack, Player player, LivingEntity target, InteractionHand hand) {
        if (player.level().isClientSide()) return InteractionResult.SUCCESS;
        if (CorpCampusMod.getScore(player, "cc_role") < 4) {
            if (player instanceof ServerPlayer sp) sp.sendSystemMessage(net.minecraft.network.chat.Component.literal("[保安] Security権限が必要です。"));
            return InteractionResult.FAIL;
        }
        int role = CorpCampusMod.getScore(target, "cc_role");
        int room = CorpCampusMod.getScore(target, "cc_room_id");
        if (player instanceof ServerPlayer sp) {
            sp.sendSystemMessage(net.minecraft.network.chat.Component.literal(
                    "[スキャン] " + target.getName().getString() + "  role=" + role + "  room_id=" + room));
        }
        target.level().playSound(null, target.blockPosition(), net.minecraft.sounds.SoundEvents.VILLAGER_YES, net.minecraft.sounds.SoundSource.PLAYERS, 0.6f, 1.2f);
        return InteractionResult.SUCCESS;
    }
}
