package com.corpcampus.item;

import com.corpcampus.CorpCampusMod;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.effect.MobEffectInstance;
import net.minecraft.world.effect.MobEffects;
import net.minecraft.world.entity.LivingEntity;
import net.minecraft.world.entity.player.Player;
import net.minecraft.world.item.Item;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.level.Level;

public class StunRodItem extends Item {
    public StunRodItem(Properties props) { super(props); }

    private static boolean allowed(Player p) {
        return CorpCampusMod.getScore(p, "cc_role") >= 4;
    }

    @Override
    public void hurtEnemy(ItemStack stack, LivingEntity target, LivingEntity attacker) {
        if (attacker instanceof Player p && !allowed(p)) {
            if (attacker instanceof ServerPlayer sp) sp.sendSystemMessage(net.minecraft.network.chat.Component.literal("[保安] Security権限が必要です。"));
            return;
        }
        // low damage
        target.hurt(target.damageSources().playerAttack((Player) attacker), 2.0f);
        // Slowness II (amp 1) 3s=60t, Weakness I (amp 0) 3s
        target.addEffect(new MobEffectInstance(MobEffects.SLOWNESS, 60, 1));
        target.addEffect(new MobEffectInstance(MobEffects.WEAKNESS, 60, 0));
        target.level().playSound(null, target.blockPosition(), net.minecraft.sounds.SoundEvents.LIGHTNING_BOLT_THUNDER, net.minecraft.sounds.SoundSource.PLAYERS, 0.6f, 1.6f);
    }
}
