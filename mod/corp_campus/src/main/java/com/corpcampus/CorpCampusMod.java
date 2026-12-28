package com.corpcampus;

import com.corpcampus.block.ElevatorBlock;
import com.corpcampus.block.ICCardReaderBlock;
import com.corpcampus.network.StatusSync;
import com.corpcampus.network.StatusSyncPayload;
import com.mojang.brigadier.arguments.IntegerArgumentType;
import net.fabricmc.api.ModInitializer;
import net.fabricmc.fabric.api.command.v2.CommandRegistrationCallback;
import net.fabricmc.fabric.api.networking.v1.PayloadTypeRegistry;
import net.minecraft.commands.Commands;
import net.minecraft.core.BlockPos;
import net.minecraft.core.Registry;
import net.minecraft.core.registries.BuiltInRegistries;
import net.minecraft.core.registries.Registries;
import net.minecraft.network.chat.Component;
import net.minecraft.resources.Identifier;
import net.minecraft.resources.ResourceKey;
import net.minecraft.server.level.ServerLevel;
import net.minecraft.server.level.ServerPlayer;
import net.minecraft.sounds.SoundEvent;
import net.minecraft.sounds.SoundSource;
import net.minecraft.world.item.BlockItem;
import net.minecraft.world.item.Item;
import net.minecraft.world.level.block.Block;
import net.minecraft.world.level.block.state.BlockBehaviour;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class CorpCampusMod implements ModInitializer {
    public static final String MOD_ID = "corp_campus";
    public static final Logger LOGGER = LoggerFactory.getLogger(MOD_ID);

    public static final ResourceKey<Block> IC_CARD_READER_KEY = ResourceKey.create(
            Registries.BLOCK, Identifier.fromNamespaceAndPath(MOD_ID, "ic_card_reader"));
    public static final ResourceKey<Item> IC_CARD_READER_ITEM_KEY = ResourceKey.create(
            Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "ic_card_reader"));

    public static final ResourceKey<Block> ELEVATOR_BLOCK_KEY = ResourceKey.create(
            Registries.BLOCK, Identifier.fromNamespaceAndPath(MOD_ID, "elevator_block"));
    public static final ResourceKey<Item> ELEVATOR_BLOCK_ITEM_KEY = ResourceKey.create(
            Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "elevator_block"));

    /** Phase A: カスタム効果音IDは ResourcePack の assets/corp_campus/sounds.json で定義する。 */
    public static SoundEvent customSound(String path) {
        return SoundEvent.createVariableRangeEvent(
                Identifier.fromNamespaceAndPath(MOD_ID, path));
    }

    public static final SoundEvent SFX_CARD_OK = customSound("sfx.card_ok");
    public static final SoundEvent SFX_CARD_DENY = customSound("sfx.card_deny");
    public static final SoundEvent SFX_EV_CHIME = customSound("sfx.ev_chime");
    public static final SoundEvent SFX_EV_MOVE = customSound("sfx.ev_move");
    public static final SoundEvent SFX_DOOR_HEAVY = customSound("sfx.door_heavy");
    public static final SoundEvent SFX_UI_CLICK = customSound("sfx.ui_click");
    public static final SoundEvent SFX_LOG_ALERT = customSound("sfx.log_alert");
    public static final SoundEvent SFX_SIREN_LOOP = customSound("sfx.siren_loop");

    public static final Block IC_CARD_READER = Registry.register(
            BuiltInRegistries.BLOCK,
            IC_CARD_READER_KEY,
            new ICCardReaderBlock(BlockBehaviour.Properties.of()
                    .setId(IC_CARD_READER_KEY)
                    .strength(2.0f, 6.0f))
    );

    public static final Item IC_CARD_READER_ITEM = Registry.register(
            BuiltInRegistries.ITEM,
            IC_CARD_READER_ITEM_KEY,
            new BlockItem(IC_CARD_READER, new Item.Properties().setId(IC_CARD_READER_ITEM_KEY))
    );

    public static final Block ELEVATOR_BLOCK = Registry.register(
            BuiltInRegistries.BLOCK,
            ELEVATOR_BLOCK_KEY,
            new ElevatorBlock(BlockBehaviour.Properties.of()
                    .setId(ELEVATOR_BLOCK_KEY)
                    .strength(2.5f, 8.0f))
    );

    public static final Item ELEVATOR_BLOCK_ITEM = Registry.register(
            BuiltInRegistries.ITEM,
            ELEVATOR_BLOCK_ITEM_KEY,
            new BlockItem(ELEVATOR_BLOCK, new Item.Properties().setId(ELEVATOR_BLOCK_ITEM_KEY))
    );

    @Override
    public void onInitialize() {
        PayloadTypeRegistry.clientboundPlay().register(
                StatusSyncPayload.TYPE, StatusSyncPayload.STREAM_CODEC);
        StatusSync.register();

        CommandRegistrationCallback.EVENT.register((dispatcher, registryAccess, environment) ->
                dispatcher.register(Commands.literal("corp_campus_ev")
                        .then(Commands.argument("x", IntegerArgumentType.integer())
                                .then(Commands.argument("y", IntegerArgumentType.integer())
                                        .then(Commands.argument("z", IntegerArgumentType.integer())
                                                .executes(ctx -> {
                                                    ServerPlayer player = ctx.getSource().getPlayerOrException();
                                                    int x = IntegerArgumentType.getInteger(ctx, "x");
                                                    int y = IntegerArgumentType.getInteger(ctx, "y");
                                                    int z = IntegerArgumentType.getInteger(ctx, "z");
                                                    ServerLevel level = player.level();
                                                    BlockPos targetPos = new BlockPos(x, y, z);

                                                    if (!level.getBlockState(targetPos).is(ELEVATOR_BLOCK)) {
                                                        player.sendSystemMessage(Component.literal("[EV] 指定された階にエレベーターがありません。"));
                                                        return 0;
                                                    }

                                                    double destX = x + 0.5;
                                                    double destY = y + 1.0;
                                                    double destZ = z + 0.5;
                                                    level.playSound(null, player.blockPosition(),
                                                            SFX_EV_MOVE, SoundSource.BLOCKS, 0.7f, 1.0f);
                                                    player.teleportTo(destX, destY, destZ);
                                                    level.playSound(null, BlockPos.containing(destX, destY, destZ),
                                                            SFX_EV_CHIME, SoundSource.BLOCKS, 1.0f, 1.2f);
                                                    player.sendSystemMessage(Component.literal(
                                                            "[EV] " + ElevatorBlock.floorLabel(y) + " に到着しました。"));
                                                    return 1;
                                                }))))));

        LOGGER.info("[CorpCampus] Mod initialized (modid: {})", MOD_ID);
    }
}
