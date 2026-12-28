package com.corpcampus.client;

import com.corpcampus.CorpCampusMod;
import com.corpcampus.block.ElevatorBlock;
import net.fabricmc.api.ClientModInitializer;
import net.fabricmc.api.EnvType;
import net.fabricmc.api.Environment;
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

    private CorpCampusClient() {
    }

    @Override
    public void onInitializeClient() {
        HudElementRegistry.addLast(STATUS_HUD_ID, new StatusHud());
    }

    public static void openElevatorScreen(Level level, BlockPos pos) {
        List<Integer> floors = ElevatorBlock.collectFloors(level, pos);
        Minecraft.getInstance().setScreenAndShow(
                new ElevatorScreen(pos.getX(), pos.getY(), pos.getZ(), floors));
    }
}
