package com.corpcampus;

import com.corpcampus.block.ElevatorBlock;
import com.corpcampus.block.ICCardReaderBlock;
import com.corpcampus.item.StunRodItem;
import com.corpcampus.item.TaserGunItem;
import com.corpcampus.item.IdScannerItem;
import com.corpcampus.item.HandcuffsItem;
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
import net.minecraft.world.item.CreativeModeTab;
import net.minecraft.world.item.ItemStack;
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

    // Step S-3: 防具・制服・コンビニ商品・伝票・武器アイテム登録
    public static final ResourceKey<Item> SUIT_JACKET_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "suit_jacket"));
    public static final Item SUIT_JACKET = Registry.register(BuiltInRegistries.ITEM, SUIT_JACKET_KEY, new Item(new Item.Properties().setId(SUIT_JACKET_KEY)));

    public static final ResourceKey<Item> SUIT_PANTS_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "suit_pants"));
    public static final Item SUIT_PANTS = Registry.register(BuiltInRegistries.ITEM, SUIT_PANTS_KEY, new Item(new Item.Properties().setId(SUIT_PANTS_KEY)));

    public static final ResourceKey<Item> CHEF_UNIFORM_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "chef_uniform"));
    public static final Item CHEF_UNIFORM = Registry.register(BuiltInRegistries.ITEM, CHEF_UNIFORM_KEY, new Item(new Item.Properties().setId(CHEF_UNIFORM_KEY)));

    public static final ResourceKey<Item> STORE_UNIFORM_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "store_uniform"));
    public static final Item STORE_UNIFORM = Registry.register(BuiltInRegistries.ITEM, STORE_UNIFORM_KEY, new Item(new Item.Properties().setId(STORE_UNIFORM_KEY)));

    public static final ResourceKey<Item> CONCIERGE_UNIFORM_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "concierge_uniform"));
    public static final Item CONCIERGE_UNIFORM = Registry.register(BuiltInRegistries.ITEM, CONCIERGE_UNIFORM_KEY, new Item(new Item.Properties().setId(CONCIERGE_UNIFORM_KEY)));

    public static final ResourceKey<Item> TACTICAL_HELMET_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "tactical_helmet"));
    public static final Item TACTICAL_HELMET = Registry.register(BuiltInRegistries.ITEM, TACTICAL_HELMET_KEY, new Item(new Item.Properties().setId(TACTICAL_HELMET_KEY)));

    public static final ResourceKey<Item> TACTICAL_VEST_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "tactical_vest"));
    public static final Item TACTICAL_VEST = Registry.register(BuiltInRegistries.ITEM, TACTICAL_VEST_KEY, new Item(new Item.Properties().setId(TACTICAL_VEST_KEY)));

    public static final ResourceKey<Item> TACTICAL_LEGGINGS_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "tactical_leggings"));
    public static final Item TACTICAL_LEGGINGS = Registry.register(BuiltInRegistries.ITEM, TACTICAL_LEGGINGS_KEY, new Item(new Item.Properties().setId(TACTICAL_LEGGINGS_KEY)));

    public static final ResourceKey<Item> TACTICAL_BOOTS_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "tactical_boots"));
    public static final Item TACTICAL_BOOTS = Registry.register(BuiltInRegistries.ITEM, TACTICAL_BOOTS_KEY, new Item(new Item.Properties().setId(TACTICAL_BOOTS_KEY)));

    public static final ResourceKey<Item> CLEANROOM_SUIT_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "cleanroom_suit"));
    public static final Item CLEANROOM_SUIT = Registry.register(BuiltInRegistries.ITEM, CLEANROOM_SUIT_KEY, new Item(new Item.Properties().setId(CLEANROOM_SUIT_KEY)));

    public static final ResourceKey<Item> NV_GOGGLES_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "nv_goggles"));
    public static final Item NV_GOGGLES = Registry.register(BuiltInRegistries.ITEM, NV_GOGGLES_KEY, new Item(new Item.Properties().setId(NV_GOGGLES_KEY)));

    public static final ResourceKey<Item> STUN_ROD_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "stun_rod"));
    public static final Item STUN_ROD = Registry.register(BuiltInRegistries.ITEM, STUN_ROD_KEY, new StunRodItem(new Item.Properties().setId(STUN_ROD_KEY)));

    public static final ResourceKey<Item> TASER_GUN_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "taser_gun"));
    public static final Item TASER_GUN = Registry.register(BuiltInRegistries.ITEM, TASER_GUN_KEY, new TaserGunItem(new Item.Properties().setId(TASER_GUN_KEY)));

    public static final ResourceKey<Item> RIOT_SHIELD_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "riot_shield"));
    public static final Item RIOT_SHIELD = Registry.register(BuiltInRegistries.ITEM, RIOT_SHIELD_KEY, new Item(new Item.Properties().setId(RIOT_SHIELD_KEY)));

    public static final ResourceKey<Item> HANDCUFFS_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "handcuffs"));
    public static final Item HANDCUFFS = Registry.register(BuiltInRegistries.ITEM, HANDCUFFS_KEY, new HandcuffsItem(new Item.Properties().setId(HANDCUFFS_KEY)));

    public static final ResourceKey<Item> ID_SCANNER_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "id_scanner"));
    public static final Item ID_SCANNER = Registry.register(BuiltInRegistries.ITEM, ID_SCANNER_KEY, new IdScannerItem(new Item.Properties().setId(ID_SCANNER_KEY)));

    public static final ResourceKey<Item> SMOKE_CAPSULE_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "smoke_capsule"));
    public static final Item SMOKE_CAPSULE = Registry.register(BuiltInRegistries.ITEM, SMOKE_CAPSULE_KEY, new Item(new Item.Properties().setId(SMOKE_CAPSULE_KEY)));

    public static final ResourceKey<Item> IC_CARD_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "ic_card"));
    public static final Item IC_CARD = Registry.register(BuiltInRegistries.ITEM, IC_CARD_KEY, new Item(new Item.Properties().setId(IC_CARD_KEY)));

    public static final ResourceKey<Item> MASTER_KEY_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "master_key"));
    public static final Item MASTER_KEY = Registry.register(BuiltInRegistries.ITEM, MASTER_KEY_KEY, new Item(new Item.Properties().setId(MASTER_KEY_KEY)));

    public static final ResourceKey<Item> LOCKDOWN_CARD_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "lockdown_card"));
    public static final Item LOCKDOWN_CARD = Registry.register(BuiltInRegistries.ITEM, LOCKDOWN_CARD_KEY, new Item(new Item.Properties().setId(LOCKDOWN_CARD_KEY)));

    public static final ResourceKey<Item> COMPANY_TABLET_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "company_tablet"));
    public static final Item COMPANY_TABLET = Registry.register(BuiltInRegistries.ITEM, COMPANY_TABLET_KEY, new Item(new Item.Properties().setId(COMPANY_TABLET_KEY)));

    public static final ResourceKey<Item> SECURITY_TABLET_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "security_tablet"));
    public static final Item SECURITY_TABLET = Registry.register(BuiltInRegistries.ITEM, SECURITY_TABLET_KEY, new Item(new Item.Properties().setId(SECURITY_TABLET_KEY)));

    public static final ResourceKey<Item> BENTO_BOX_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "bento_box"));
    public static final Item BENTO_BOX = Registry.register(BuiltInRegistries.ITEM, BENTO_BOX_KEY, new Item(new Item.Properties().setId(BENTO_BOX_KEY)));

    public static final ResourceKey<Item> COFFEE_CUP_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "coffee_cup"));
    public static final Item COFFEE_CUP = Registry.register(BuiltInRegistries.ITEM, COFFEE_CUP_KEY, new Item(new Item.Properties().setId(COFFEE_CUP_KEY)));

    public static final ResourceKey<Item> ENERGY_DRINK_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "energy_drink"));
    public static final Item ENERGY_DRINK = Registry.register(BuiltInRegistries.ITEM, ENERGY_DRINK_KEY, new Item(new Item.Properties().setId(ENERGY_DRINK_KEY)));

    public static final ResourceKey<Item> WORK_SLIP_KITCHEN_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "work_slip_kitchen"));
    public static final Item WORK_SLIP_KITCHEN = Registry.register(BuiltInRegistries.ITEM, WORK_SLIP_KITCHEN_KEY, new Item(new Item.Properties().setId(WORK_SLIP_KITCHEN_KEY)));

    public static final ResourceKey<Item> WORK_SLIP_LOGISTICS_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "work_slip_logistics"));
    public static final Item WORK_SLIP_LOGISTICS = Registry.register(BuiltInRegistries.ITEM, WORK_SLIP_LOGISTICS_KEY, new Item(new Item.Properties().setId(WORK_SLIP_LOGISTICS_KEY)));

    public static final ResourceKey<Item> PATROL_LOG_CHIP_KEY = ResourceKey.create(Registries.ITEM, Identifier.fromNamespaceAndPath(MOD_ID, "patrol_log_chip"));
    public static final Item PATROL_LOG_CHIP = Registry.register(BuiltInRegistries.ITEM, PATROL_LOG_CHIP_KEY, new Item(new Item.Properties().setId(PATROL_LOG_CHIP_KEY)));


    public static final java.util.List<Item> CORP_CAMPUS_ITEMS = java.util.List.of(
        ELEVATOR_BLOCK_ITEM,
        IC_CARD_READER_ITEM,
        SUIT_JACKET,
        SUIT_PANTS,
        CHEF_UNIFORM,
        STORE_UNIFORM,
        CONCIERGE_UNIFORM,
        TACTICAL_HELMET,
        TACTICAL_VEST,
        TACTICAL_LEGGINGS,
        TACTICAL_BOOTS,
        CLEANROOM_SUIT,
        NV_GOGGLES,
        STUN_ROD,
        TASER_GUN,
        RIOT_SHIELD,
        HANDCUFFS,
        ID_SCANNER,
        SMOKE_CAPSULE,
        IC_CARD,
        MASTER_KEY,
        LOCKDOWN_CARD,
        COMPANY_TABLET,
        SECURITY_TABLET,
        BENTO_BOX,
        COFFEE_CUP,
        ENERGY_DRINK,
        WORK_SLIP_KITCHEN,
        WORK_SLIP_LOGISTICS,
        PATROL_LOG_CHIP
    );

    public static final CreativeModeTab CORP_CAMPUS_TAB = Registry.register(
            BuiltInRegistries.CREATIVE_MODE_TAB,
            Identifier.fromNamespaceAndPath(MOD_ID, "corp_campus"),
            CreativeModeTab.builder(CreativeModeTab.Row.TOP, 0)
                    .icon(() -> new ItemStack(SUIT_JACKET))
                    .title(Component.translatable("itemGroup.corp_campus"))
                    .displayItems((params, output) -> {
                        for (Item it : CORP_CAMPUS_ITEMS) output.accept(it);
                    })
                    .build()
    );


    public static int getScore(net.minecraft.world.entity.Entity entity, String objName) {
        net.minecraft.world.scores.Scoreboard sb = entity.level().getScoreboard();
        net.minecraft.world.scores.Objective obj = sb.getObjective(objName);
        if (obj == null) return 0;
        net.minecraft.world.scores.ScoreAccess score = sb.getOrCreatePlayerScore(entity, obj);
        return score.get();
    }
    public static void setScore(net.minecraft.world.entity.Entity entity, String objName, int val) {
        net.minecraft.world.scores.Scoreboard sb = entity.level().getScoreboard();
        net.minecraft.world.scores.Objective obj = sb.getObjective(objName);
        if (obj == null) return;
        net.minecraft.world.scores.ScoreAccess score = sb.getOrCreatePlayerScore(entity, obj);
        score.set(val);
    }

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
