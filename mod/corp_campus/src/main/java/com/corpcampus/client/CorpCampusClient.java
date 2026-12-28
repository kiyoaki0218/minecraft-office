package com.corpcampus.client;

import com.corpcampus.CorpCampusMod;
import com.corpcampus.block.ElevatorBlock;
import com.corpcampus.network.StatusSyncPayload;
import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.api.EnvType;
import net.fabricmc.api.Environment;
import net.fabricmc.fabric.api.client.networking.v1.ClientPlayNetworking;
import net.fabricmc.fabric.api.client.rendering.v1.hud.HudElementRegistry;
import net.minecraft.client.Minecraft;
import net.minecraft.core.BlockPos;
import net.minecraft.resources.Identifier;
import net.minecraft.world.level.Level;

import java.util.List;

@Environment(EnvType.CLIENT)
public final class CorpCampusClient implements ClientModInitializer {
    public static final Identifier STATUS_HUD_ID =
            Identifier.fromNamespaceAndPath(CorpCampusMod.MOD_ID, "status_hud");

    public CorpCampusClient() {
    }

    @Override
    public void onInitializeClient() {
        HudElementRegistry.addLast(STATUS_HUD_ID, new StatusHud());
        ClientPlayNetworking.registerGlobalReceiver(StatusSyncPayload.TYPE, (payload, context) ->
                context.client().execute(() -> StatusHud.updateFromServer(
                        payload.credit(),
                        payload.timePhase(),
                        payload.alert(),
                        payload.lockdown())));
    }

    public static void openElevatorScreen(Level level, BlockPos pos) {
        List<Integer> floors = ElevatorBlock.collectFloors(level, pos);
        Minecraft.getInstance().setScreenAndShow(
                new ElevatorScreen(pos.getX(), pos.getY(), pos.getZ(), floors));
    }
}
