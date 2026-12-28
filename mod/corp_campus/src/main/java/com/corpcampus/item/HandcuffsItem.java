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

public class HandcuffsItem extends Item {
    public HandcuffsItem(Properties props) { super(props); }

    @Override
    public InteractionResult interactLivingEntity(ItemStack stack, Player player, LivingEntity target, InteractionHand hand) {
        if (player.level().isClientSide()) return InteractionResult.SUCCESS;
        if (CorpCampusMod.getScore(player, "cc_role") < 4) {
            if (player instanceof ServerPlayer sp) sp.sendSystemMessage(net.minecraft.network.chat.Component.literal("[保安] Security権限が必要です。"));
            return InteractionResult.FAIL;
        }
        // transfer to cell A (12,49,50)
        target.teleportTo(12.5, 49.0, 50.5);
        CorpCampusMod.setScore(target, "cc_room_id", 1);
        CorpCampusMod.setScore(target, "cc_jailed", 1);
        CorpCampusMod.setScore(target, "cc_jail_timer", 0);
        target.level().playSound(null, target.blockPosition(), net.minecraft.sounds.SoundEvents.IRON_GOLEM_REPAIR, net.minecraft.sounds.SoundSource.PLAYERS, 0.8f, 1.0f);
        if (player instanceof ServerPlayer sp) sp.sendSystemMessage(net.minecraft.network.chat.Component.literal("[保安] " + target.getName().getString() + " を独房Aへ連行しました。"));
        return InteractionResult.SUCCESS;
    }
}
