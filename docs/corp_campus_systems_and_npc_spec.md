# corp_campus システム拡張・アイテム・車両・NPC ID仕様書

> **目的**  
> Google Antigravity / Freebuff / Kiro のどれに作業を振っても **IDズレ・命名ブレを起こさないための正本（レジストリ）** です。  
> すべての Mod 要素は名前空間 **`corp_campus:`**、DataPack スコア/タグは接頭辞 **`cc_`** で統一します。

---

## 1. 共通命名規則・前提環境

- **対象環境**：Minecraft Java Edition **26.3** + **Fabric**（Mod ID：`corp_campus`）
- **ID書式**：すべて小文字スネークケース（例：`corp_campus:security_camera`）
- **既存スコア連携**：`cc_role` (`0`〜`6`) / `cc_credit` / `cc_alert` (`0`〜`2`) / `cc_jailed` / `cc_time_phase` (`0`〜`3`,`9`) / `cc_room_id` / `cc_room_expire`

---

## 2. 監視カメラ・セキュリティ系 ブロック＆仕様

| ブロックID | 名称 | 状態 / BlockState | 主な挙動・連携 | 実装優先度 |
| :--- | :--- | :--- | :--- | :-: |
| `corp_campus:security_camera` | 監視カメラ | `facing`, `alert(bool)` | 監視室端末から**カメラ視点一時切替**（3D映像貼付はしない軽量方式）。`cc_alert=2`で赤LED点灯 | Tier 1 |
| `corp_campus:camera_terminal` | 監視室操作端末 | `facing`, `cam_group(int)` | 右クリックで登録済みカメラ一覧UIを開き、選択カメラの視点へ切替（`Shift`/ESCで復帰） | Tier 1 |
| `corp_campus:card_reader` | ICカードリーダー | `facing`, `req_role(0-6)`, `status(idle/ok/ng)` | 既存ゲート拡張。`cc_role` / `room_id` を判定し、認証音＋レッドストーン出力 | 実装済拡張 |
| `corp_campus:biometric_panel` | 生体認証パネル | `facing`, `req_role(4-6)` | 役員・証拠庫(`D2-LOCK-EV1`)向けの上位認証。通過ログ(`cc_log_seq`)を必ず加算 | Tier 2 |
| `corp_campus:fire_shutter` | 防火/封鎖シャッター | `open(bool)`, `lockdown(bool)` | 複数マス上下開閉。`cc_time_phase=9`（非常事態）時に自動降下して区画封鎖 | Tier 2 |
| `corp_campus:alert_beacon` | 赤色警戒灯 | `active(bool)` | `cc_alert=2` または `cc_time_phase=9` で点灯・点滅＋警告SE発報 | Tier 2 |
| `corp_campus:motion_sensor` | 人感センサー | `facing`, `triggered(bool)` | 前方6ブロック以内のプレイヤー検知（立入禁止区画・深夜警備連動） | Tier 2 |
| `corp_campus:metal_detector` | 金属探知ゲート | `facing`, `alert(bool)` | インベントリ内の武器タグ(`#corp_campus:weapons`)所持者を検知してブザー | Tier 3 |
| `corp_campus:emergency_button` | 非常通報ボタン | `facing`, `pressed(bool)` | 押下で `cc_alert=2`＋監視室通知＋対象座標ログ | Tier 2 |
| `corp_campus:digital_signage` | 動的サイネージ | `facing`, `mode(clock/alert/menu)` | 時刻・時間帯・警備レベル・食堂メニューを表示する薄型ディスプレイ | Tier 3 |

### 監視カメラ視点切替の安全設計（軽量・こけない方式）
1. カメラ設置時に固有の `cam_id`（例：`B1-CAM-01`, `D2-CAM-CELLA`）と座標・向きを保存。
2. 監視室端末から選択すると、プレイヤーをその座標の一時カメラ状態（操作制限・無敵・HUD表示「LIVE / 復帰: Shift」）へ移行。
3. 解除またはダメージ/ログアウト時は必ず元の監視室座標へ戻す。

---

## 3. 装備・武器・ガジェット・生活アイテム ID一覧

### 3-1. 装備・制服・防具（`custom_model_data` または Modアイテム）

| アイテムID | 部位・種別 | 対象役職/用途 | 効果・特徴 |
| :--- | :--- | :--- | :--- |
| `corp_campus:suit_jacket` / `suit_pants` | 上下防具 | `Employee` / `Executive` | ビジネススーツ（RPで色違い展開） |
| `corp_campus:chef_uniform` | 上下防具 | `Service`（厨房） | 白衣・エプロン（B棟3系統厨房用） |
| `corp_campus:store_uniform` | 胴防具 | `Service`（コンビニ） | コンビニ制服（統一ブランドカラー） |
| `corp_campus:concierge_uniform` | 上下防具 | ホテルスタッフ | B棟5Fフロント・迎賓用 |
| `corp_campus:tactical_helmet` / `vest` / `leggings` / `boots` | 一式防具 | `Security`（警備） | 黒×グレー防弾テイスト。防御強化 |
| `corp_campus:cleanroom_suit` | 一式防具 | C棟R&D / 水耕 | 白・水色のクリーンルーム服 |
| `corp_campus:nv_goggles` | 頭装備 | `Security` / 夜間 | 装着中に暗視効果（停電・深夜巡回用） |

### 3-2. 武器・警備ガジェット（タグ `#corp_campus:weapons` で一括管理）

| アイテムID | 種別 | 効果・ギミック | 使用権限目安 |
| :--- | :--- | :--- | :--- |
| `corp_campus:stun_rod` | 近接 | 低ダメージ＋鈍足II・弱体化I（3秒）＋放電SE | `Security+` |
| `corp_campus:taser_gun` | 短距離遠隔 | 射程8m。非致死拘束（鈍足IV 4秒＋発光5秒＋CT 5秒） | `Security+` |
| `corp_campus:riot_shield` | 盾 | 警備用ポリカーボネート風シールド（防御演出） | `Security+` |
| `corp_campus:handcuffs` | 拘束具 | 対象プレイヤー/囚人NPCを独房A〜Eへ連行・転送するRP用 | `Security+` |
| `corp_campus:id_scanner` | 調査端末 | 右クリックした対象の `cc_role` と `cc_room_id` を表示 | `Security+` |
| `corp_campus:smoke_capsule` | 演出投擲 | 視界遮断パーティクル展開（制圧・脱獄イベント用） | `Security+` / 演出 |

### 3-3. カード・端末・商業/業務アイテム

| アイテムID | 用途 | 補足（`custom_data` / 連携） |
| :--- | :--- | :--- |
| `corp_campus:ic_card` | 共通ICカード | `role_level(0-6)`, `role_name`, `room_id`, `issued_day` |
| `corp_campus:master_key` | 全解錠キー | `Master`専用。使用時に必ず `cc_log_seq` 加算 |
| `corp_campus:lockdown_card` | 非常閉鎖キー | 使用で `cc_time_phase=9` / `cc_alert=2` 切替 |
| `corp_campus:company_tablet` | 社内スマホ/端末 | GUIで残高・現在階・EV呼出・通知・業務状況を表示 |
| `corp_campus:security_tablet` | 警備端末 | 警報レベル・収監数・カメラ一覧へアクセス |
| `corp_campus:bento_box` | 弁当 | コンビニ決済（`150 CR`）・満腹回復 |
| `corp_campus:coffee_cup` | コーヒー | 移動速度上昇（短時間） |
| `corp_campus:energy_drink` | エナドリ | 採掘・移動速度上昇（短時間） |
| `corp_campus:work_slip_kitchen` | 納品伝票 | 厨房・配膳クエスト用（報酬 `300 CR`） |
| `corp_campus:work_slip_logistics` | 配送伝票 | 物流・搬入クエスト用（報酬 `350 CR`） |
| `corp_campus:patrol_log_chip` | 巡回ログ | 警備巡回クエスト用（報酬 `400 CR`） |

---

## 4. 車両・地下シャトル・交通インフラ仕様

### 4-1. 車両エンティティ（**物理を簡略化してバグ防止**）

| エンティティID | 名称 | 走行方式（安全制約） | 主な運用エリア |
| :--- | :--- | :--- | :--- |
| `corp_campus:underground_shuttle` | 地下専用シャトル | **レール/ウェイポイント固定パス**（運転不要） | B3F地下シャトル駅（`Y=40/41` 東西往復） |
| `corp_campus:security_cart` | 警備電動カート | **平坦面限定・速度と向きのみ**（段差登坂なし） | 中央広場・B2F裏サービスリング |
| `corp_campus:vip_limousine` | VIPリムジン | 平坦道路限定・最大4人乗り（演出兼移動） | A棟地下車寄せ・外周通り |
| `corp_campus:cargo_forklift` | 搬入電動リフト | 低速・荷物演出用 | C棟搬入ドック〜B2F裏廊下 |

### 4-2. 交通インフラブロック

| ブロックID | 名称 | 機能 |
| :--- | :--- | :--- |
| `corp_campus:ev_charger` | EV充電ドック | 車両の装飾＋隣接駐車時の充電演出（パーティクル/音） |
| `corp_campus:bollards` | 昇降式車止め | `Security`カード／レッドストーンで上下昇降 |
| `corp_campus:escalator_step` | エスカレーター | 進行方向へ滑らかに押し出す移動補助ブロック |
| `corp_campus:shuttle_platform_door` | ホームドア | シャトル到着時のみ自動開放 |

---

## 5. 軽量NPC 設計仕様（`corp_campus:campus_npc`）

複雑な会話AIや自由探索は入れず、**1つの共通エンティティ `corp_campus:campus_npc`** をタグと `custom_data` で切り替えることで開発量を最小化します。

### 5-1. データ・スコア構造

| キー / タグ | 意味 | 値の例 |
| :--- | :--- | :--- |
| `cc_npc_role` | 役職ID | `reception` / `clerk` / `chef` / `worker` / `security` / `logistics` / `inmate` |
| `cc_npc_home` | 待機拠点座標 | `(X, Y, Z)`（勤務先・独房など） |
| `cc_npc_route` | 巡回/通勤ルートID | 例：`route_b1f_hall`, `route_d2_patrol` |
| `cc_npc_skin` | 見た目バリアント | リソースパックのテクスチャ名と1対1対応 |

### 5-2. 役職別シフト表（`cc_time_phase` 連動）

| 役職 (`cc_npc_role`) | 朝 (`0`) | 昼 (`1`) | 夜 (`2`) | 深夜 (`3`) | 非常時 (`9`) | インタラクション |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `reception`（受付） | A1F/B5F常駐 | 常駐 | 常駐 | 1名のみ | 避難メッセージ | 案内・ホテル窓口 |
| `clerk`（コンビニ） | レジ常駐 | レジ常駐 | レジ常駐 | レジ常駐 | 警報警告 | 弁当/飲料販売 |
| `chef`（厨房） | 仕込み | 配膳フル稼働 | 後片付け | 退勤/待機 | 待機 | 厨房クエスト発注 |
| `worker`（一般社員） | 駅→オフィス | 食堂・広場 | 帰宅移動 | 退勤（非表示可） | 避難姿勢 | 街の人口感・挨拶 |
| `security`（警備） | ゲート配置 | 巡回 | 巡回 | **重点巡回** | **警報地点へ接近** | 警備クエスト・尋問 |
| `logistics`（搬入） | 荷捌き | 待機 | 搬入 | **裏リング稼働** | 待機 | 物流クエスト発注 |
| `inmate`（囚人） | 独房待機 | 取調室移動可 | 独房待機 | 独房就寝 | ロック維持 | 取調/脱獄イベント |

---

## 6. AIへの段階投入順（1機能 = 1プロンプト）

1. **Step S-1（Antigravity）**：`security_camera` ＋ `camera_terminal`（視点一時切替のみ）を `corp_campus` Mod へ追加。
2. **Step S-2（Antigravity）**：`fire_shutter` ＋ `alert_beacon` ＋ `emergency_button` を追加し、`cc_alert=2` / `cc_time_phase=9` と連動。
3. **Step S-3（Freebuff）**：防具・制服・コンビニ商品・伝票・武器アイテムの登録と `sounds.json` / テクスチャ雛形JSONを作成。
4. **Step S-4（Antigravity）**：`stun_rod` / `taser_gun` / `id_scanner` / `handcuffs` の動作実装。
5. **Step S-5（Antigravity）**：`campus_npc` 共通エンティティと時間帯シフト切り替えを実装。
6. **Step S-6（Antigravity）**：最後に `underground_shuttle`（レール固定パス）と `security_cart`（平坦限定）を追加。
