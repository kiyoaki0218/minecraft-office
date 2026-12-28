package com.corpcampus.client;

import com.corpcampus.block.ElevatorBlock;
import net.fabricmc.api.EnvType;
import net.fabricmc.api.Environment;
import net.fabricmc.fabric.api.client.rendering.v1.hud.HudElement;
import net.minecraft.client.DeltaTracker;
import net.minecraft.client.Minecraft;
import net.minecraft.client.gui.Font;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.client.multiplayer.ClientLevel;
import net.minecraft.client.player.LocalPlayer;
import net.minecraft.network.chat.Component;
import net.minecraft.world.scores.Objective;
import net.minecraft.world.scores.ReadOnlyScoreInfo;
import net.minecraft.world.scores.ScoreHolder;
import net.minecraft.world.scores.Scoreboard;

import java.util.ArrayList;
import java.util.List;

/**
 * Phase A: 右上に表示する極細ステータスHUD。
 * 表示項目: フロア名（プレイヤーY座標から算出） / 時間帯 / CR残高 / 警戒状態。
 * 値はクライアントへ同期済みのスコアボード（cc_*）から読み取る。
 */
@Environment(EnvType.CLIENT)
public class StatusHud implements HudElement {
    private static final int MARGIN = 4;
    private static final int PAD_X = 4;
    private static final int PAD_Y = 3;
    private static final int LINE_H = 10;

    private static final int COL_BG = 0x98101822;
    private static final int COL_ACCENT = 0xFFD4AF37;
    private static final int COL_FLOOR = 0xFF7FE7FF;
    private static final int COL_LABEL = 0xFFB0BEC5;
    private static final int COL_CREDIT = 0xFFFFD54A;
    private static final int COL_OK = 0xFF66E066;
    private static final int COL_WARN = 0xFFFFB300;
    private static final int COL_DANGER = 0xFFFF5555;

    private record Segment(String text, int color) {
    }

    private record Snapshot(int credit, int timePhase, int alert, int lockdown) {
    }

    private static volatile Snapshot synced;

    /** サーバーから同期された最新のステータスを保持する。 */
    public static void updateFromServer(int credit, int timePhase, int alert, int lockdown) {
        synced = new Snapshot(credit, timePhase, alert, lockdown);
    }

    @Override
    public void extractRenderState(GuiGraphicsExtractor extractor, DeltaTracker deltaTracker) {
        Minecraft mc = Minecraft.getInstance();
        LocalPlayer player = mc.player;
        ClientLevel level = mc.level;
        if (player == null || level == null) {
            return;
        }

        Snapshot snapshot = synced;
        int credit;
        int phase;
        int alert;
        int lockdown;
        if (snapshot != null) {
            credit = snapshot.credit();
            phase = snapshot.timePhase();
            alert = snapshot.alert();
            lockdown = snapshot.lockdown();
        } else {
            // 初回パケット到着までのフォールバック（クライアント側スコアボード）
            Scoreboard sb = level.getScoreboard();
            String playerName = player.getScoreboardName();
            credit = score(sb, "cc_credit", playerName, 0);
            phase = score(sb, "cc_time_phase", "#global", 0);
            alert = score(sb, "cc_alert", "#global", 0);
            lockdown = score(sb, "cc_lockdown", "#global", 0);
        }

        String floor = ElevatorBlock.floorLabel(ElevatorBlock.floorHeightAt(player.getY()));
        String phaseText = phaseLabel(phase);
        int phaseColor = phaseColor(phase);
        String alertText;
        int alertColor;
        if (lockdown == 1 || alert >= 2 || phase == 9) {
            alertText = "非常";
            alertColor = COL_DANGER;
        } else if (alert >= 1) {
            alertText = "警戒";
            alertColor = COL_WARN;
        } else {
            alertText = "平常";
            alertColor = COL_OK;
        }

        List<Segment> row1 = List.of(
                new Segment(floor, COL_FLOOR),
                new Segment("  |  ", COL_LABEL),
                new Segment(phaseText, phaseColor)
        );
        List<Segment> row2 = List.of(
                new Segment("CR ", COL_LABEL),
                new Segment(Integer.toString(credit), COL_CREDIT),
                new Segment("  |  警戒 ", COL_LABEL),
                new Segment(alertText, alertColor)
        );

        Font font = mc.font;
        int right = extractor.guiWidth() - MARGIN;
        int top = MARGIN;
        int width1 = rowWidth(font, row1);
        int width2 = rowWidth(font, row2);
        int boxW = Math.max(width1, width2);

        // 背景パネル + 左アクセントバー
        int x0 = right - boxW - PAD_X;
        int y0 = top;
        int boxH = PAD_Y * 2 + LINE_H * 2;
        extractor.fill(x0, y0, right, y0 + boxH, COL_BG);
        extractor.fill(x0, y0, x0 + 2, y0 + boxH, COL_ACCENT);

        drawRightAligned(extractor, font, right - PAD_X, y0 + PAD_Y, row1);
        drawRightAligned(extractor, font, right - PAD_X, y0 + PAD_Y + LINE_H, row2);
    }

    private static int rowWidth(Font font, List<Segment> row) {
        int w = 0;
        for (Segment s : row) {
            w += font.width(s.text());
        }
        return w;
    }

    private static void drawRightAligned(GuiGraphicsExtractor extractor, Font font,
                                         int right, int y, List<Segment> row) {
        int x = right - rowWidth(font, row);
        for (Segment s : row) {
            Component text = Component.literal(s.text());
            extractor.text(font, text, x, y, s.color(), true);
            x += font.width(text);
        }
    }

    private static int score(Scoreboard sb, String objectiveName, String holderName, int fallback) {
        Objective objective = sb.getObjective(objectiveName);
        if (objective == null) {
            return fallback;
        }
        ReadOnlyScoreInfo info = sb.getPlayerScoreInfo(ScoreHolder.forNameOnly(holderName), objective);
        return info == null ? fallback : info.value();
    }

    private static String phaseLabel(int phase) {
        return switch (phase) {
            case 0 -> "朝";
            case 1 -> "昼";
            case 2 -> "夜";
            case 3 -> "深夜";
            case 9 -> "非常";
            default -> "不明";
        };
    }

    private static int phaseColor(int phase) {
        return switch (phase) {
            case 0 -> 0xFFFFD54A;
            case 1 -> 0xFFFFFFFF;
            case 2 -> 0xFF9FB6FF;
            case 3 -> 0xFF7F9BC4;
            case 9 -> COL_DANGER;
            default -> COL_LABEL;
        };
    }
}
