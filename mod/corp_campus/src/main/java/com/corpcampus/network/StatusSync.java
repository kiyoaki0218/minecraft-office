package com.corpcampus.network;

import net.fabricmc.fabric.api.event.lifecycle.v1.ServerTickEvents;
import net.fabricmc.fabric.api.networking.v1.ServerPlayNetworking;
import net.minecraft.core.component.DataComponents;
import net.minecraft.nbt.CompoundTag;
import net.minecraft.server.MinecraftServer;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.world.item.ItemStack;
import net.minecraft.world.item.Items;
import net.minecraft.world.item.component.CustomData;
import net.minecraft.world.item.component.CustomModelData;
import net.minecraft.world.scores.Objective;
import net.minecraft.world.scores.ReadOnlyScoreInfo;
import net.minecraft.world.scores.ScoreHolder;
import net.minecraft.world.scores.Scoreboard;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * Phase A: HUD 同期と旧ICカード（custom_model_data 未付与）の互換移行。
 */
public final class StatusSync {
    private static final String[] LEGACY_CARD_MODELS = {
            "ic_card_guest",
            "ic_card_emp",
            "ic_card_service",
            "ic_card_hotel",
            "ic_card_sec",
            "ic_card_exec",
            "ic_card_admin",
    };

    private static final Map<UUID, StatusSyncPayload> LAST_SENT = new HashMap<>();
    private static int tickCounter;

    private StatusSync() {
    }

    public static void register() {
        ServerTickEvents.END_SERVER_TICK.register(StatusSync::onEndTick);
    }

    private static void onEndTick(MinecraftServer server) {
        tickCounter++;
        boolean migrateLegacy = tickCounter % 20 == 1;
        Scoreboard scoreboard = server.getScoreboard();

        for (ServerPlayer player : server.getPlayerList().getPlayers()) {
            if (migrateLegacy) {
                migrateLegacyCards(player);
            }

            StatusSyncPayload payload = new StatusSyncPayload(
                    score(scoreboard, "cc_credit", player.getScoreboardName()),
                    score(scoreboard, "cc_time_phase", "#global"),
                    score(scoreboard, "cc_alert", "#global"),
                    score(scoreboard, "cc_lockdown", "#global"));

            StatusSyncPayload previous = LAST_SENT.get(player.getUUID());
            if (!payload.equals(previous) || tickCounter % 20 == 0) {
                ServerPlayNetworking.send(player, payload);
                LAST_SENT.put(player.getUUID(), payload);
            }
        }
    }

    private static int score(Scoreboard scoreboard, String objectiveName, String holderName) {
        Objective objective = scoreboard.getObjective(objectiveName);
        if (objective == null) {
            return 0;
        }
        ReadOnlyScoreInfo info =
                scoreboard.getPlayerScoreInfo(ScoreHolder.forNameOnly(holderName), objective);
        return info == null ? 0 : info.value();
    }

    /**
     * 旧 Phase 0 の IC カードは custom_data のみで custom_model_data を持たない。
     * role_level から正しいテクスチャ用モデルキーを補完し、見た目を即時更新する。
     */
    private static void migrateLegacyCards(ServerPlayer player) {
        var inventory = player.getInventory();
        var items = inventory.getNonEquipmentItems();
        boolean changed = false;

        for (ItemStack stack : items) {
            if (stack.isEmpty() || stack.getItem() != Items.PAPER) {
                continue;
            }
            if (stack.get(DataComponents.CUSTOM_MODEL_DATA) != null) {
                continue;
            }
            CustomData customData = stack.get(DataComponents.CUSTOM_DATA);
            if (customData == null) {
                continue;
            }
            CompoundTag tag = customData.copyTag();
            if (!tag.getBooleanOr("cc_card", false)) {
                continue;
            }
            int role = tag.getIntOr("role_level", -1);
            if (role < 0 || role >= LEGACY_CARD_MODELS.length) {
                continue;
            }
            stack.set(DataComponents.CUSTOM_MODEL_DATA, new CustomModelData(
                    List.of(), List.of(), List.of(LEGACY_CARD_MODELS[role]), List.of()));
            changed = true;
        }

        if (changed) {
            inventory.setChanged();
            player.containerMenu.broadcastChanges();
        }
    }
}
