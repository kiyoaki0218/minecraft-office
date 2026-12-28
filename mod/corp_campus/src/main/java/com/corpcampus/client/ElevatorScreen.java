package com.corpcampus.client;

import com.corpcampus.block.ElevatorBlock;
import net.fabricmc.api.EnvType;
import net.fabricmc.api.Environment;
import net.minecraft.ChatFormatting;
import net.minecraft.client.gui.GuiGraphicsExtractor;
import net.minecraft.client.gui.components.Button;
import net.minecraft.client.gui.screens.Screen;
import net.minecraft.network.chat.Component;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/**
 * エレベーター専用の行先選択画面。
 * ボタンを押すと /corp_campus_ev コマンドを送って移動し、画面を閉じる。
 */
@Environment(EnvType.CLIENT)
public class ElevatorScreen extends Screen {
    private static final int BUTTON_W = 150;
    private static final int BUTTON_H = 20;
    private static final int GAP = 6;
    private static final int PANEL_PAD = 14;
    private static final int HEADER_H = 44;

    private final int shaftX;
    private final int shaftY;
    private final int shaftZ;
    private final List<Integer> floors;

    public ElevatorScreen(int shaftX, int shaftY, int shaftZ, List<Integer> floorsAscending) {
        super(Component.literal("エレベーター 行先選択"));
        this.shaftX = shaftX;
        this.shaftY = shaftY;
        this.shaftZ = shaftZ;
        this.floors = new ArrayList<>(floorsAscending);
        Collections.reverse(this.floors); // 上の階を先に表示
    }

    private int columns() {
        return this.width >= 520 ? 3 : 2;
    }

    private int rows() {
        return Math.max(1, (this.floors.size() + columns() - 1) / columns());
    }

    private int gridWidth() {
        return columns() * BUTTON_W + (columns() - 1) * GAP;
    }

    private int gridHeight() {
        return rows() * BUTTON_H + (rows() - 1) * GAP;
    }

    private int panelWidth() {
        return gridWidth() + 2 * PANEL_PAD;
    }

    private int panelHeight() {
        return HEADER_H + gridHeight() + 10 + BUTTON_H + PANEL_PAD;
    }

    private int panelX() {
        return (this.width - panelWidth()) / 2;
    }

    private int panelY() {
        return Math.max(8, (this.height - panelHeight()) / 2);
    }

    @Override
    protected void init() {
        int cols = columns();
        int gridX = panelX() + PANEL_PAD;
        int gridY = panelY() + HEADER_H;

        for (int i = 0; i < this.floors.size(); i++) {
            int floorY = this.floors.get(i);
            boolean current = floorY == this.shaftY;
            int col = i % cols;
            int row = i / cols;
            int bx = gridX + col * (BUTTON_W + GAP);
            int by = gridY + row * (BUTTON_H + GAP);

            Component label = Component.literal(
                            ElevatorBlock.floorLabel(floorY) + (current ? "  (現在)" : ""))
                    .withStyle(current ? ChatFormatting.GOLD : ChatFormatting.AQUA);
            Button button = Button.builder(label, b -> travelTo(floorY))
                    .bounds(bx, by, BUTTON_W, BUTTON_H)
                    .build();
            button.active = !current;
            this.addRenderableWidget(button);
        }

        int closeW = 120;
        Button close = Button.builder(Component.literal("閉じる"), b -> this.onClose())
                .bounds((this.width - closeW) / 2, gridY + gridHeight() + 10, closeW, BUTTON_H)
                .build();
        this.addRenderableWidget(close);
    }

    private void travelTo(int floorY) {
        if (this.minecraft != null && this.minecraft.player != null) {
            this.minecraft.player.connection.sendCommand(
                    "corp_campus_ev " + this.shaftX + " " + floorY + " " + this.shaftZ);
        }
        this.onClose();
    }

    @Override
    public void extractRenderState(GuiGraphicsExtractor extractor, int mouseX, int mouseY, float partialTick) {
        int px = panelX();
        int py = panelY();
        int pw = panelWidth();
        int ph = panelHeight();
        int centerX = this.width / 2;

        // パネル (外枠 gold / 背景 dark)
        extractor.fill(px - 2, py - 2, px + pw + 2, py + ph + 2, 0xFFD4AF37);
        extractor.fill(px, py, px + pw, py + ph, 0xF0101822);

        extractor.centeredText(this.font, this.title, centerX, py + 10, 0xFFFFD54A);
        extractor.centeredText(this.font,
                Component.literal("現在地: " + ElevatorBlock.floorLabel(this.shaftY)),
                centerX, py + 24, 0xFFB0BEC5);

        if (this.floors.size() <= 1) {
            extractor.centeredText(this.font,
                    Component.literal("同じ軸に他の階が見つかりません"),
                    centerX, py + HEADER_H + 4, 0xFFFF6B6B);
        }

        super.extractRenderState(extractor, mouseX, mouseY, partialTick);
    }

    @Override
    public boolean isPauseScreen() {
        return false;
    }

    @Override
    public boolean isInGameUi() {
        return true;
    }
}
