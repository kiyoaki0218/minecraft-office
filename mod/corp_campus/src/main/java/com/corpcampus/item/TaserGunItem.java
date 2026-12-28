package com.corpcampus.item;

import com.corpcampus.CorpCampusMod;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.InteractionHand;
import net.minecraft.world.InteractionResult;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.entity.Entity;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.Level;
import net.minecraft.world.phys.AABB;
import net.minecraft.world.phys.EntityHitResult;
import net.minecraft.world.phys.Vec3;
import net.minecraft.world.entity.projectile.ProjectileUtil;

public class TaserGunItem extends Item {
    public TaserGunItem(Properties props) { super(props); }

    @Override
    public InteractionResult use(Level level, Player player, InteractionHand hand) {
        if (level.isClientSide()) return InteractionResult.SUCCESS;
        if (CorpCampusMod.getScore(player, "cc_role") < 4) {
            if (player instanceof ServerPlayer sp) sp.sendSystemMessage(net.minecraft.network.chat.Component.literal("[保安] Security権限が必要です。"));
            return InteractionResult.FAIL;
        }
        Vec3 start = player.getEyePosition();
        Vec3 dir = player.getLookAngle();
        Vec3 end = start.add(dir.scale(8.0));
        AABB box = player.getBoundingBox().expandTowards(dir.scale(8.0)).inflate(1.0);
        EntityHitResult hit = ProjectileUtil.getEntityHitResult(player, start, end, box, e -> e instanceof LivingEntity && e != player, 64.0);
        ItemStack stack = player.getItemInHand(hand);
        if (hit != null && hit.getEntity() instanceof LivingEntity target) {
            target.addEffect(new MobEffectInstance(MobEffects.SLOWNESS, 80, 3)); // Slowness IV
            target.addEffect(new MobEffectInstance(MobEffects.GLOWING, 100, 0));
            target.level().playSound(null, target.blockPosition(), net.minecraft.sounds.SoundEvents.LIGHTNING_BOLT_THUNDER, net.minecraft.sounds.SoundSource.PLAYERS, 0.8f, 1.2f);
            player.getCooldowns().addCooldown(stack, 100); // 5s
            return InteractionResult.SUCCESS;
        }
        player.getCooldowns().addCooldown(stack, 20);
        return InteractionResult.SUCCESS;
    }
}
