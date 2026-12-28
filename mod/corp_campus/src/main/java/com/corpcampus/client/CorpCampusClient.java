package com.corpcampus.client;

import com.corpcampus.block.ElevatorBlock;
import net.fabricmc.api.EnvType;
import net.fabricmc.api.Environment;
import net.minecraft.client.Minecraft;
import net.minecraft.core.BlockPos;
import net.minecraft.world.level.Level;

import java.util.List;

@Environment(EnvType.CLIENT)
public final class CorpCampusClient {
    private CorpCampusClient() {
    }

    public static void openElevatorScreen(Level level, BlockPos pos) {
        List<Integer> floors = ElevatorBlock.collectFloors(level, pos);
        Minecraft.getInstance().setScreenAndShow(
                new ElevatorScreen(pos.getX(), pos.getY(), pos.getZ(), floors));
    }
}
