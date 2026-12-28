# Step 3-4: MVP 見た目・音ポリッシュ用チェックリスト

> 本ファイルは `resourcepack/corp_campus_rp/` および `mod/corp_campus/` のテクスチャ・サウンドを仕上げるためのチェックリストです。

## 1. サウンド割り当て（`assets/corp_campus/sounds.json`）

| イベント名 | 用途 | 推奨OGGファイル |
| :--- | :--- | :--- |
| `corp_campus:door.auto_open` | 自動ドア開 | `sounds/door/auto_open.ogg` |
| `corp_campus:door.auto_close` | 自動ドア閉 | `sounds/door/auto_close.ogg` |
| `corp_campus:gate.auth_ok` | ICゲート認証OK（「ピッ」） | `sounds/gate/auth_ok.ogg` |
| `corp_campus:gate.auth_deny` | ICゲート認証NG（「ブー」） | `sounds/gate/auth_deny.ogg` |
| `corp_campus:pos.checkout` | POSレジ決済音 | `sounds/pos/checkout.ogg` |
| `corp_campus:ev.arrive` | エレベーター到着チャイム | `sounds/ev/arrive.ogg` |
| `corp_campus:alarm.siren` | 立入禁止警報サイレン | `sounds/alarm/siren.ogg` |

## 2. テクスチャ作成チェックリスト

- [ ] `textures/item/ic_card_role_0.png`（Guest：灰）
- [ ] `textures/item/ic_card_role_1.png`（Employee：青）
- [ ] `textures/item/ic_card_role_2.png`（Service：緑）
- [ ] `textures/item/ic_card_role_3.png`（Hotel Guest：金）
- [ ] `textures/item/ic_card_role_4.png`（Security：赤）
- [ ] `textures/item/ic_card_role_5.png`（Executive：紫）
- [ ] `textures/item/ic_card_role_6.png`（Master：黒＋金）
- [ ] `textures/item/bento.png`（コンビニ弁当）
- [ ] `textures/block/ic_card_reader_off.png`（待機・赤LED）
- [ ] `textures/block/ic_card_reader_on.png`（認証OK・緑LED）
- [ ] `textures/block/elevator_block.png`（エレベーター床・アルミ縞板風）

## 3. ブランドカラー統一ルール（`corporate_campus_master_spec.md` 第1章準拠）

- **A棟（本社/役員）**：白 × シャンパンゴールド × 黒枠ガラス
- **B棟（商業/ホテル）**：木目 × 暖色照明 × アースカラー
- **C棟（R&D/インフラ）**：ライトグレー × 黒フレーム × 青LED
- **D棟（保安/牢屋）**：打ちっぱなし灰 × 黒鋼 × 赤警告灯
