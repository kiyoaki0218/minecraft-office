package com.corpcampus.network;

import com.corpcampus.CorpCampusMod;
import net.minecraft.network.FriendlyByteBuf;
import net.minecraft.network.codec.StreamCodec;
import net.minecraft.network.protocol.common.custom.CustomPacketPayload;
import net.minecraft.resources.Identifier;

/**
 * Phase A: サーバー側の cc_* スコアボード値をクライアントHUDへ同期する。
 * 非表示スロットのスコアボードはバニラが更新を配信しないため、Modのカスタムパケットで送る。
 */
public record StatusSyncPayload(int credit, int timePhase, int alert, int lockdown)
        implements CustomPacketPayload {
    public static final CustomPacketPayload.Type<StatusSyncPayload> TYPE =
            new CustomPacketPayload.Type<>(
                    Identifier.fromNamespaceAndPath(CorpCampusMod.MOD_ID, "status_sync"));

    public static final StreamCodec<FriendlyByteBuf, StatusSyncPayload> STREAM_CODEC =
            CustomPacketPayload.codec(StatusSyncPayload::write, StatusSyncPayload::read);

    private void write(FriendlyByteBuf buf) {
        buf.writeVarInt(credit);
        buf.writeVarInt(timePhase);
        buf.writeVarInt(alert);
        buf.writeVarInt(lockdown);
    }

    private static StatusSyncPayload read(FriendlyByteBuf buf) {
        return new StatusSyncPayload(
                buf.readVarInt(),
                buf.readVarInt(),
                buf.readVarInt(),
                buf.readVarInt());
    }

    @Override
    public CustomPacketPayload.Type<? extends CustomPacketPayload> type() {
        return TYPE;
    }
}
