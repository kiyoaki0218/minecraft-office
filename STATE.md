# STATE.md — 現在の進捗・AI引き継ぎバトン

> **運用ルール**：各AIは作業終了時に必ず「1. 現在地」と「2. 最新引き継ぎ」を上書き更新してください。
> **Git運用（2026-12-27〜）**：ステップ完了時はコミットとあわせて `git push` も行う（ユーザー指示）。
> 次に別のAIへバトンを渡すときは、**「まず `AGENTS.md` と `STATE.md` を読んで、記載された次のステップだけ進めてください」** と伝えればOKです。

---

## 1. 現在地

| 項目 | 現在の状態 |
| :--- | :--- |
| **対象環境** | Minecraft Java **26.3** + **Fabric** |
| **現在のフェーズ** | **Phase A 実装＋不具合修正完了（実機再確認待ち）**。Phase 4 は Step 4-6（契約期限・D2ロック統一・ロックダウン・cc_light）まで実装済み。次世代化は Phase A 完了、Phase B〜D 未着手 |
| **直近で完了したStep** | **Phase A 不具合修正＋サイレン永続ループ修正＋ICカード未反映の原因特定（RP未読み込み。options正規化済み・Minecraft再起動でRP有効化待ち）** |
| **次に着手するStep** | **Phase A 実機再確認**（問題なければ Phase B: 電源系統 `cc_pwr_main/backup`・監査ログ記録API に着手可） |
| **最新Gitコミット** | `d5aa19e` `feat: Step S-3 register armor, uniforms, products, receipts, weapons items`（前コミットは `75e3b35`） |
| **ワールド起動・動作状況** | `corp_campus-0.1.0.jar` と `fabric-api-0.170.0+26.3.jar` を `%APPDATA%\.minecraft\mods\` に配置済み |

---

## 2. 最新引き継ぎ（AIが毎回更新）

- **担当AI**：Antigravity（ICカードテクスチャ不具合の原因調査）
- **更新日**：2026-12-28
  - **ICカードのテクスチャが変わらない原因（コード不具合ではなくRP未読み込み）**:
    - **事実**: 実機ログ（`%APPDATA%\.minecraft\logs\latest.log` 19:24〜19:31）の `Reloading ResourceManager:` に `file/corp_campus_rp` が含まれず、`corp_campus:sfx.siren_loop` / `sfx.ui_click` / `voice.alert_on` 等がすべて `Unable to play unknown soundEvent` になっていた。つまり ResourcePack が1度も読み込まれていない状態だった（HUDとDatapackはMod/DP側で動くため正常に見える）。ICカードの `assets/minecraft/items/paper.json`・モデル・テクスチャ・`sounds.json` はすべてRP側にあるため未反映だった。
    - **原因**: 旧 `pack.mcmeta` が 26.3 非互換だった頃にユーザーがRPを選択したため `incompatibleResourcePacks` に `file/corp_campus_rp` が残っていた。`pack.mcmeta` を `min_format:[97,1]`/`max_format:[97,1]` に修正した後の起動で、バニラの `Options.loadSelectedResourcePacks` が「互換になったので incompatible リストから削除」する際、選択済みセットへは追加しない分岐に入り、その起動ではRPが読み込まれなかった（ログ73行目: `Removed resource pack file/corp_campus_rp from incompatibility list because it's now compatible`）。
    - **状態**: `latest.log` 起動時に `incompatibleResourcePacks` は空へ更新済み。現在の `options.txt` は `resourcePacks:["vanilla","file/corp_campus_rp"]` / `incompatibleResourcePacks:[]` となっており、**次回起動でRPが自動的に読み込まれる**。またはゲーム内 `Options → Resource Packs` で有効化→適用（F3+T）でも即時反映可能。
    - **静的検証**: `paper.json` の `minecraft:select` + `custom_model_data` index 0、モデル/テクスチャ、26.3の `CustomModelDataProperty`/`Sound.Event` の仕様、`sounds.json` の `"type":"event"` 形式はすべて26.3で有効であることを確認済み（コード変更なし）。
    - **次の1ステップ**: ユーザーがMinecraftを再起動（またはRP有効化）後、`/function corp_campus:give_card_0` でICカードテクスチャ反映と、`time_set_9` のサイレン鳴動を実機確認。
- **担当AI**：Antigravity（サイレン不具合修正）
- **更新日**：2026-12-28
  - **警報・ロックダウン時のサイレン永続ループ修正**:
    - **原因**: `lockdown_tick.mcfunction` の `playsound ... master @a ~ ~ ~ 1 1.0` はティック実行時、発信点がワールドスポーン基準になり、音量1.0では16ブロック以内にしか届かず建物内のプレイヤーに聞こえなかった。さらにサイレンは `cc_lockdown=1` 限定で、不法侵入警報（`cc_alert=2` のみ）では鳴らなかった。`sfx.siren_loop`（`event.raid.horn`）は約6.9秒あるが20tickごとに再生していた。
    - **修正**: `lockdown_tick.mcfunction` を `cc_alert=2` の間、`as @a at @s run playsound corp_campus:sfx.siren_loop master @s ~ ~ ~ 1 1.0` で各プレイヤー位置に約7秒周期（140tick、初回は即時）でループ再生し続ける方式へ変更。警報解除・ロックダウン解除で停止。`lockdown_start` / `lockdown_end` / `security_tick`（侵入通知）/ `security_reset` の通知音も各プレイヤー位置で再生するよう修正。
    - **音量**: `resourcepack/corp_campus_rp/assets/corp_campus/sounds.json` の `sfx.siren_loop` 音量を 0.45 → 0.7 に引き上げ。
    - **検証**: `tools/phase_a/check_phase_a.py` に「サイレンは `cc_alert=2` かつ `as @a at @s` で再生」の静的検査を追加し OK。ワールド `saves/検証/datapacks/corp_campus` と `%APPDATA%\.minecraft\resourcepacks\corp_campus_rp\assets\corp_campus\sounds.json` へ同期済み（Mod jar 変更なし）。
    - **実機確認依頼**: `/reload` 後、`/function corp_campus:time_set_9` でロックダウンしてサイレンが約7秒周期で持続的に聞こえること、`/function corp_campus:time_set_0` で停止すること、立入禁止区画侵入（`cc_alert=2`）でもサイレンが鳴り `security_reset` で止まることを確認。
    - **次の1ステップ**: サイレン実機確認フィードバック。問題なければ Phase B（電源系統 `cc_pwr_main/backup`・監査ログ記録API）へ。
- **担当AI**：Antigravity（Phase A 不具合修正）
- **更新日**：2026-12-28
  - **Phase A 実機報告3件＋ログ不具合の修正**:
    - **HUD同期**: 非表示スコアボードはバニラがクライアントへ更新を配信しないため、Modに `StatusSyncPayload`（`status_sync`：`cc_credit` / `cc_time_phase` / `cc_alert` / `cc_lockdown`）を追加。`CorpCampusMod.onInitialize()` で `PayloadTypeRegistry.clientboundPlay()` 登録＋`StatusSync` の `ServerTickEvents.END_SERVER_TICK` を開始し、`CorpCampusClient` で `ClientPlayNetworking.registerGlobalReceiver` により `StatusHud.updateFromServer()` へ反映（未受信時は従来のクライアントスコアボード参照fallback）。
    - **旧ICカード表示**: `StatusSync.migrateLegacyCards()` が1秒ごとに各プレイヤーのインベントリを走査し、`paper`＋`custom_data.cc_card=true` かつ `custom_model_data` 未設定の旧カードへ `role_level` 0..6 に応じた `ic_card_guest/emp/service/hotel/sec/exec/admin` の `CustomModelData`（strings index 0）を付与。変更時は `setChanged()`＋`containerMenu.broadcastChanges()` で同期。
    - **`give_card` 構文**: `give_card_0..6.mcfunction` の `}],minecraft:custom_model_data=` を `},minecraft:custom_model_data=` に修正（ログのコマンド解析失敗を解消）。
    - **D2ロック関数**: `d2_lock_{A,B,C,D,E,EV1,G1}_{close,open}.mcfunction` を小文字（例 `d2_lock_a_close`）へ改名し、`d2_locks_close/open`・`security_tick`・`tools/phase4/gen_security.py` の参照を更新（ログの invalid path / 参照解析失敗を解消）。
    - **`pack.mcmeta`**: RP を `min_format: [97,1]` / `max_format: [97,1]`、DP を `min_format: 121` / `max_format: 121` へ更新（26.3 の必須形式。旧 `pack_format`/`supported_formats` の警告を解消）。
    - **検査**: `tools/phase_a/check_phase_a.py` に pack.mcmeta 形式・D2関数名の小文字/参照存在・`give_card` の `]` 誤記・`StatusSync.java` の同期/移行キー検査を追加し、全件 OK。`gradlew.bat --offline build` は BUILD SUCCESSFUL。
    - **同期済み**: 新 jar（`corp_campus-0.1.0.jar`）を `%APPDATA%\.minecraft\mods\`、datapack 106ファイルを `saves/検証/datapacks/corp_campus\`、`pack.mcmeta` を `%APPDATA%\.minecraft\resourcepacks\corp_campus_rp\` へコピー済み。
    - **実機確認依頼**: ワールド再起動後に `/reload` → `/function corp_campus:give_card_0`〜`_6` でICカードの見た目と追加、既存ICカード7枚の見た目更新、右上HUDの時間帯・CR・警戒表示の更新を確認。RP（`corp_campus_rp`）が有効になっていることも確認。
    - **次の1ステップ**: 実機再確認フィードバック対応。問題なければ Phase B（電源系統 `cc_pwr_main/backup`・監査ログ記録API）へ。
- **担当AI**：Antigravity（Phase A 実装）
- **更新日**：2026-12-28
  - **Phase A 実装（実機確認待ち）**:
    - **テクスチャ**: `tools/phase_a/gen_textures.py` で 16x16 のアイテム18種（ICカード9種: `ic_card_guest` / `emp` / `service` / `hotel` / `sec` / `exec` / `admin` / `audit` / `fake`、`bento`、`audit_ledger`、`radio_transceiver`、`stun_baton`、`maint_wrench`、`evidence_case`、`breaker_key`、`room_receipt`、32x32 の `sec_tablet`）とブロック3種（`ic_card_reader_off/on`、`elevator_block`）を生成し、RP の `assets/corp_campus/textures/{item,block}/` に配置。ブロック3種は RP 無効時のフォールバックとして Mod jar の `assets/corp_campus/textures/block/` にも同梱し、Mod のブロックモデル参照を `corp_campus:block/*` に変更。
    - **アイテム表示経路**: 旧 `corp_campus:ic_card` / `corp_campus:bento` の item 定義と `ic_card_role_0..6` モデルを削除。`assets/minecraft/items/paper.json` と `rabbit_stew.json` を新設し、`minecraft:select`（`property: minecraft:custom_model_data` / `index: 0`）で `strings` の値に応じて `corp_campus:item/*` を出し分け、fallback はバニラの紙・シチュー。`give_card_0..6.mcfunction` に `minecraft:custom_model_data={strings:["..."]}` を追加（0 Guest→`ic_card_guest`、1 Employee→`ic_card_emp`、2 Service→`ic_card_service`、3 Hotel Guest→`ic_card_hotel`、4 Security→`ic_card_sec`、5 Executive→`ic_card_exec`、6 Master→`ic_card_admin`）。`pos_buy.mcfunction` の弁当に `strings:["bento"]` を追加。
    - **効果音**: `sounds.json` を計画書の17ID（`sfx.*` 8 / `voice.*` 5 / `bgm.*` 4）に刷新。ffmpeg が無いため全件 `"type": "event"` でバニラ音イベントへ仮割当（例: `sfx.card_ok`→`block.note_block.pling`、`sfx.card_deny`→`block.note_block.bass`、`sfx.ev_chime`→`block.note_block.chime`、`sfx.door_heavy`→`block.iron_door.close`、`sfx.siren_loop`→`event.raid.horn`）。字幕キー `subtitles.corp_campus.<id>` を `assets/corp_campus/lang/ja_jp.json` / `en_us.json` に登録。
    - **効果音配線**: datapack 22関数と生成器4本（`gen_security.py` / `gen_hotel_dp.py` / `gen_time_jobs.py` / `gen_d.py`）の認証・チェックイン・ロックダウン・警報・一部扉音を `corp_campus:sfx.*` / `corp_campus:voice.*` に置換（`hotel_doors`・業務クエスト・客室以外の大量扉音はバニラ維持）。Mod は `CorpCampusMod.customSound()` と SFX 定数を追加し、`ElevatorBlock` / `ICCardReaderBlock` / `corp_campus_ev` コマンドの再生音を差し替え。
    - **HUD**: `CorpCampusClient` に `ClientModInitializer` を実装し、`fabric.mod.json` に `"client": ["com.corpcampus.client.CorpCampusClient"]` を追加。`HudElementRegistry.addLast(Identifier.fromNamespaceAndPath("corp_campus","status_hud"), new StatusHud())` で右上に半透明パネル＋金アクセントの2行HUDを表示（1行目: フロア名 | 時間帯、2行目: `CR` 残高 | 警戒）。フロア名は `ElevatorBlock.FLOOR_HEIGHTS` と `floorHeightAt(playerY)` から算出（`cc_floor` は不使用）。値はクライアントのスコアボードから `cc_credit`（プレイヤー名）、`cc_time_phase` / `cc_alert` / `cc_lockdown`（`#global`）を取得。
    - **検証**: `python tools/phase_a/check_phase_a.py` が OK（PNG 21種のサイズ・RGBA・非透過、JSON構文、モデル／テクスチャ参照切れ、バニラ参照、`sounds.json` の17IDと全 `event` 参照のバニラ `sounds.json` 存在、字幕キー、`give_card`／`pos_buy` の `custom_model_data` 整合、HUD配線）。`gradlew.bat --offline build` は BUILD SUCCESSFUL。jar を `%APPDATA%\.minecraft\mods\corp_campus-0.1.0.jar`、RP を `%APPDATA%\.minecraft\resourcepacks\corp_campus_rp\` に配置し、ワールド `saves/検証` の datapack 22関数を同期済み。
    - **起動クラッシュ修正（2026-12-28）**: `CorpCampusClient` のコンストラクタを `private` にしていたため Fabric の client entrypoint 生成が `IllegalAccessException` で失敗（`Initializing game` クラッシュ）。`public CorpCampusClient()` に修正して再ビルドし、`%APPDATA%\.minecraft\mods\corp_campus-0.1.0.jar` を差し替え済み。再発防止として `tools/phase_a/check_phase_a.py` に public コンストラクタ検査を追加。
    - **残課題**: 実機確認（RP有効化→`/reload`→`give_card_0..6` の見た目・HUD右上表示・効果音再生）、`.ogg` 本番音源への差し替え（`"type": "file"`）、BGM／環境音の再生トリガー、バニラ音が残る扉・業務音の扱い。
    - **次の1ステップ**: 実機確認フィードバック対応。問題なければ Phase B（電源系統 `cc_pwr_main/backup`・監査ログ記録API）。
- **担当AI**：Kiro
- **更新日**：2026-12-28
  - **2026-12-28 次世代化3点セット受領・計画統合**：
    - ユーザーが以下の3ファイルを新設した。
      - `corp_campus.html`（プロジェクトルート）: 次世代化・脱マイクラビジョンの HTML ビジュアル資料
      - `blueprint/corp_campus_evolution_tracker.xlsx`: Phase A〜D の進捗トラッカー（Excel）
      - `docs/corp_campus_evolution_plan.md`: Phase A〜D の詳細実装計画書（テクスチャ・音・UI・6大連動システム・ロードマップ）
    - `docs/decisions.md` に「次世代化3点セット受領・Phase A〜D 正式化」として記録済み。
    - `CAMPUS_MAP.html` の `#next` セクションに Phase A〜D 参照リンクと概要を追記済み。
    - `AGENTS.md` のフォルダ構成に3ファイルを追記済み。
    - **Phase A〜D の概要**（詳細は `docs/corp_campus_evolution_plan.md`）:
      - Phase A: RP/HUD（15種テクスチャ・sounds.json・極細ステータスHUD）/ 主担当: Freebuff + Antigravity
      - Phase B: 電源系統（`cc_pwr_main/backup`）・監査ログ記録API / 主担当: Antigravity + Kiro
      - Phase C: `cc_trust` 信用スコア・軽量NPC・ホテル予約/監視カメラ/監査ログ専用UI / 主担当: Freebuff + Antigravity
      - Phase D: 壁色/階別カラー・A棟/C棟/中央広場/スカイブリッジ統合建築 / 主担当: Freebuff + Antigravity
    - **次の一手**: Phase A の最初の一歩として `sounds.json` 最小テンプレートと `ic_card_*` 5種テクスチャ定義を確定する（`docs/corp_campus_evolution_plan.md` §8「次のアクション」参照）。Phase 4 実機確認が先に来た場合はそちらを優先。
- **担当AI**：Freebuff
- **更新日**：2026-12-28
  - **2026-12-28 Step 4-6（確定仕様 課題4・7・11・12）**:
    - **ホテル契約期限**: objective `cc_room_expire` を追加。チェックイン成功時に 24,000 tick（20分）を設定し、`phase4_tick` から毎tick呼ぶ `hotel_expire_tick` が残り1で `hotel_expire` を実行して `#room<ID>` を空室に戻す。既存契約は期限未設定なら自動補完。チェックアウトで期限0。管理者用 `/function corp_campus:hotel_force_checkout` で全室一括強制チェックアウト。
    - **D2-LOCK-* 統一**: 新規 `tools/phase4/gen_security.py` に D2-LOCK-A〜E / G1 / EV1 の7扉を登録し、個別 `d2_lock_<id>_close/open`・一括 `d2_locks_close/open`・マーカー再配置 `d2_locks_build`（entity タグ `cc_d2_lock` / `cc_d2_<id>`）を生成。`security_tick` は独房A閉鎖に `d2_lock_A_close` を使い、`security_reset` は通常時に `d2_locks_open` で全7扉を開錠（ロックダウン中は収監解除のみ）。
    - **非常事態ロックダウン**: `time_set_9` / `time_phase_9` → `lockdown_start` が `#global cc_lockdown=1`・`cc_alert=2`、自動ドア2か所を `iron_bars`、ICゲート2か所を壁、厨房扉2・テスト客室扉・D棟連絡扉3・D2全7扉・ホテル全102室を閉鎖し、全照明マーカーを `redstone_lamp[lit=true]` へ切替。`lockdown_tick` が20tickごとにサイレン（pling）。`door_tick` / `hotel_doors` / `d_door_tick` は `#global cc_lockdown=1` 中に開かない。`time_set_0〜3` で戻ると `time_apply` が `lockdown_end` を実行して復元。objective `cc_lockdown` 追加（`#global` 0/1、`#siren`）。
    - **cc_light マーカー照明**: `gen_time_jobs.py` が全 `build_*.mcfunction` の `sea_lantern` 796灯を走査し、`build_light_markers` で marker entity を配置（hallway 420＝うち deep 23、office 376）。`time_lights_dim`（昼: 廊下のみ減光）、`time_lights_min`（深夜: 廊下＋office）、`time_lights_full`（全点灯）はマーカーを `execute as @e[type=minecraft:marker,...] at @s run setblock ~ ~ ~` で切替え、座標ハードコードを廃止。`load` でマーカー未配置なら `build_light_markers` / `d2_locks_build` を自動実行。
    - 追加・更新ファイル: `tools/phase4/gen_security.py`、`gen_hotel_dp.py`、`gen_time_jobs.py`、`gen_d.py`、`load.mcfunction`、`phase4_tick.mcfunction`、`door_tick.mcfunction`、`security_tick.mcfunction`、`security_reset.mcfunction`、`d_door_tick.mcfunction`、`hotel_*.mcfunction`、`time_*.mcfunction`、`build_light_markers.mcfunction`、`d2_lock_*.mcfunction`、`d2_locks_*.mcfunction`、`lockdown_*.mcfunction`、`docs/phase4_layout_plan.md`、`CAMPUS_MAP.html`、`docs/decisions.md`。
    - 静的検証: 全103関数の参照切れなし（D2個別関数は大文字IDのため検査スクリプトの正規表現外だがファイル存在確認済み）、`hotel_doors` 開放条件612行すべて `cc_lockdown` ガード済み、`build_light_markers` 796マーカー、`time_lights_dim/min/full` のロール別参照一致。ワールド `saves/検証` の datapack に全関数を同期済み。**ゲーム内確認は未実施**（`/reload` → ホテル期限・D2開閉・`time_set_9`→`time_set_0`・照明切替）。
  - **2026-12-28 新設計図の同期確認・方針確定**:
    - `blueprint/corporate_campus_bd_expansion_blueprint.xlsx` を読み込み、`phase4_layout_plan.md` 準拠の最新版（2026-12-28 15:07 更新）であることを確認した。B5F/B6Fの間取り・EV西口 `X=43, Z=22..23`・階段40マス（B5F/B6F/D1F〜3F/DB2F）・D棟B2F独房B〜E/G1/EV-01・脱出サイロ `X-23..-19, Z68..71`・東北スカイブリッジ `B6F Y=98`（610回避で `Z=-24..-21` 推奨）が現状の建築・計画と一致。
    - これにより **建築側の作り直し（6〜9ステップ案）は不要** と確定。今後の設計図は `docs/phase4_layout_plan.md` を正とし、Excelは同期済み版を維持する。`docs/decisions.md` に追記済み。
    - `docs/phase4_layout_plan.md` の旧「新規資料との差異（未適用・要判断）」節は「新規資料との同期状況（2026-12-28 同期済み）」へ更新済み。
  - **2026-12-28 追加修正（看板の文字欠け・鉄ドア音・階段段差・EV表示/UI）**:
    - 看板: 看板描画が1行を90pxで切り、先頭片だけ描くため長い行の後半が消えていた。`gen_signs_furniture.py` の全看板（98枚＋客室メニュー5枚）を1行88px以内に短縮し、1行目の太字を廃止（gold・yellowは維持）。幅チェック（>88pxで失敗）を追加。例: `権限: 宿泊者以上`、`[5F] フロント受付`、`[14F] リラックス`、`[5F] 客室メニュー` / `内線 501` / `朝食 7:00-10:00`。
    - 鉄ドア音: `door_tick` / `hotel_doors`（客室102室） / `d_door_tick` の開閉時（下半分）に `playsound minecraft:block.iron_door.open|close master @a <x> <y> <z> 0.8 1.0` を追加。ICゲートは pitch 1.2。
    - 階段: 各階の階段が踊り場より1段低く終わり、登り終わりに1ブロックジャンプが必要だった。段数・階段室は変えず、**各階の踊り場入口1マスを階段ブロックに置換**（B棟1F〜15F、D棟1F〜3F）。`gen_b_low.py` / `gen_b_hotel.py` / `gen_d.py` を修正。シミュレーションで全階の連続性を確認（エラー0）。
    - EV: `ElevatorBlock.floorLabel` を全17停対応（`5F (Y=92)` など）。右クリックで専用画面 `ElevatorScreen`（3列ボタン・現在階は無効表示・「閉じる」）を開くよう変更（`CorpCampusClient` 新規、`useWithoutItem`/`useItemOn` 両対応）。Mod は `BUILD SUCCESSFUL`、`%APPDATA%\.minecraft\mods\corp_campus-0.1.0.jar` 更新済み。
    - ワールド `saves/検証` の datapack に変更関数（`build_b2f_ext`〜`build_b15f`, `build_d_above`, `build_signs`, `build_room_furniture`, `hotel_doors`, `d_door_tick`, `door_tick`）を同期済み。**ゲーム内確認は未実施**（看板の全文表示・扉音・階段・EV画面）。
    - 扉音の連続再生バグ修正: 音の条件が「変化後の状態」を見ていて開閉中ずっと鳴っていた。音を状態変化の直前に1回だけ鳴らす順序に修正（`door_tick` / `hotel_doors` / `d_door_tick`、生成器も更新）。
    - 新設計図 `corporate_campus_bd_expansion_blueprint.xlsx` は未変更。矛盾（B5F/B6F階段 `X81..85,Z25..29` と既存階段室 `X84..87,Z-31..-22`、D階段 `X10..12,Z41..43`、D独房・G1・EV1配置）は `docs/phase4_layout_plan.md` に記載。
  - **2026-12-28 新規資料受領**: `docs/corp_campus_systems_and_npc_spec.md`（Mod要素・NPC IDレジストリ、Step S-1〜S-6）と `blueprint/corporate_campus_bd_expansion_blueprint.xlsx`（B5F/B6F/D1F〜3F/DB2Fの1ブロック設計図）を配置。EV位置は現状と一致。B5F/B6Fの間取り・階段位置とD棟の階段・独房配置は現状のStep 4-2/4-3建築と食い違うため、再建築するかは要判断。差異は `docs/phase4_layout_plan.md`「新規資料との差異」に記載。
  - **Step 4-5（確定仕様 課題1・2）**: 生成器 `tools/phase4/gen_elevator.py` → `build_elevator.mcfunction`（109コマンド）。EVシャフト `X43..46, Z21..24` を 3F(Y78)〜15F(Y152) に延伸（床パッド `smooth_stone_slab`・外周 `gray_concrete`・出入口は西壁 `X=43, Z22..23`）。全17停（Y=48/56/64/71/78/85/92/98/104/110/116/122/128/134/140/146/152）の `(44, Y, 22)` に `corp_campus:elevator_block` を設置。B1Fは床がないため仮停止床 `polished_diorite` を追加。実行順は全建築のあとに `/function corp_campus:build_elevator`。既存3F〜15Fの壁・扉・家具・照明とはシャフト内で非衝突、各階の廊下アクセス（`X=42, Z22..23`）確認済み。`mod/`（未コミット）は触っておらず `ElevatorBlock.floorLabel` は 48/56/64/71 のままなので3F以上は「Y=○○」表示（移動は可能）。**ゲーム内確認は未実施**（`/reload` → 全建築 → `build_elevator` → シャフト内のブロックを右クリック）。
  - **2026-12-27 時間帯サイクルの修正**: `time_advance` が `#global cc_time_phase` を連続代入していたため1回で複数フェーズ進み、常に同じ時間帯（昼表示）になっていた。`#next` に次の値を入れてから `#global` へ反映する方式に変更。ワールドコピーへ同期済み。
- **今回の追加（Step 4-8: 確定仕様 課題16）**：
  - 生成器 `tools/phase4/gen_signs_furniture.py`（看板一覧は `tools/phase4/signs.json`）→ `build_signs.mcfunction`（主要ゾーンの壁看板 **98枚**、`oak_wall_sign`＋`data merge block` で `front_text` 4行（1.21.5+ の素の SNBT コンポーネント `{text:"..."}`）: `[フロア] ゾーン名` / `権限: ○○以上`）と `build_room_furniture.mcfunction`（ホテル代表客室 501・601・610・611・612 に TV=`black_concrete`＋`smooth_quartz`枠 3幅×3高、社内端末=`lectern`、メニュー看板=`[フロア] ルームサービス`）。
  - 南西スイート（X11）のソファを Z=30 へ移動（6F〜13Fの `build_b6f..b13f` を再生成）。
  - 実行順: 既存建築のあとに `/function corp_campus:build_signs` → `/function corp_campus:build_room_furniture`。
  - **注意**: 実機ワールド `saves/検証/datapacks/corp_campus` はプロジェクトのコピー。`build_signs` / `build_room_furniture` と更新した `build_b6f..b13f` は 2026-12-27 に同期済み。以後の変更も都度コピーが必要。
  - 検証: 看板98枚すべて「空気マス＋背面が固体ブロック」を確認、家具セルは既存建築と衝突なし、ブロックID有効。**ゲーム内確認は未実施**（看板テキストとTVの見た目を確認のこと）。
- **今回の追加（Step 4-2 / 4-3 / 4-4）**：
  - **Step 4-2**（B棟5F〜15F）: 生成器 `tools/phase4/gen_b_hotel.py` → `build_b5f`〜`build_b15f`（11本）。階高は **6ピッチ**（5F=92, 6F=98, 7F=104, 8F=110, 9F=116, 10F=122, 11F=128, 12F=134, 13F=140, 14F=146, 15F=152）。14F=温浴スパ、15F=展望レストラン＆バー（室内153..157、天井158、屋根159..160）。
  - 客室102室（5F: 501..506 の6室、6F〜13F: `<階>01..12` の12室/階）、客室扉 `iron_door` の座標は `tools/phase4/hotel_rooms.json`。5F中央区画はフロントロビー（チェックイン `(64,93,-5)` / チェックアウト `(62,93,-5)`）。
  - 予約・鍵（`gen_hotel_dp.py`）: `hotel_init`（`#room<ID>` を0で初期化）/ `hotel_tick` / `hotel_checkin` / `hotel_checkout` / `hotel_deny` / `hotel_doors`。`cc_room_id` スコアボード（プレイヤー=部屋ID、偽プレイヤー `#room<ID>`=0空室/1使用中）を再利用。チェックインは `cc_role>=3`＋メインハンドICカード。扉は部屋ID一致＋`cc_role>=3`＋カードで開閉。
  - 廊下照明（時間帯消灯用）は `tools/phase4/lamps_hotel.json`（297灯）。
  - 注意（修正済み）: 5Fシェルの天井位置が誤って階段を塞いでいたため `shell()` を「室内4高（fy+1..fy+4）＋天井 fy+5」に修正。階段室の扉開口が壁埋め戻しで塞がれないよう `floor_layout` → `stairwell6` の順に変更。
  - **Step 4-3**（D棟）: 生成器 `tools/phase4/gen_d.py` → `build_d_above.mcfunction`（地上1F=64/2F=71/3F=78、屋根84、階段室 X15..18/Z57..66、1F北玄関 Z=40 X-2..1）/ `build_d_under_ext.mcfunction`（B1F=56/B2F=48 の X-24..24,Z40..72 拡張、既存MVPとの開口 B1F X=8 Z47..48 / B2F X=8 Z41..42、新設鉄扉7か所、脱出サイロ X-23..-19/Z68..71、1F梯子シャフト延長）/ `d_door_tick.mcfunction`（新設7扉を Security(role>=4)＋カードで開閉）。廊下照明は `tools/phase4/lamps_d.json`（71灯）。
  - **Step 4-4**（時間帯・業務）: 生成器 `tools/phase4/gen_time_jobs.py` → `time_tick` / `time_advance` / `time_apply` / `time_phase_0..3,9` / `time_set_0..3,9` / `time_lights_dim` / `time_lights_full`（廊下照明 **420灯** を `sea_lantern`⇄`smooth_quartz`（D地下 y=54/62 は `polished_deepslate`）で切替）。`#global cc_time_phase`（0朝/1昼/2夜/3深夜/9非常）、1フェーズ=6000tick=5分。
  - 業務クエスト: プレート9か所（`build_job_plates`）と `job_tick` / `job_j1a..j3d` / `jobs`。J1 調理・配膳 300 CR（受付 73,65,-27 → 調理 44,65,-22 → 配膳 70,65,-10）、J2 物流運搬 350 CR（85,65,-12 → 85,72,-12）、J3 警備巡回 400 CR（-12,65,61 → 44,65,18 → 45,72,-3 → 20,57,50）。
  - `phase4_tick.mcfunction` 新規、`door_tick.mcfunction` 末尾から毎tick呼び出し。`status.mcfunction` を room/job/time/CR 表示に拡張。`load.mcfunction` / `tick.mcfunction` は未変更（既存 objective の再利用のみ）。
  - 実行順: `/reload` → 既存: `build_b1f`→`build_b1f_ext`→`build_b2f`→`build_b2f_ext`→`build_b3f`→`build_b4f` → `build_b5f`→…→`build_b15f` → `build_d_base`→`build_d_above`→`build_d_under_ext` → `build_corridor` → `build_job_plates` → （Step 4-8）`build_signs`→`build_room_furniture`。
  - 詳細座標と「設計書との矛盾・情報不足（要調整）」一覧は `docs/phase4_layout_plan.md` に記載（階高6ピッチ、EVは5F以上未対応、D棟・ホテル・時間帯・報酬のAI設計など16項目）。
  - 静的検証: ブロックID/JSON/関数参照 `bad: 0`、客室扉102すべて一致、ランプ297+71すべて `sea_lantern`、BFS（扉開放扱い）で48ターゲットすべて到達・客室扉セル102すべて到達。**ゲーム内確認は未実施**。
- **今回の追加（Step 4-1）**：
  - B棟フルサイズ `X:40..88, Z:-32..32` の 1F〜4F を生成する mcfunction を4本追加。レイアウトと座標は `docs/phase4_layout_plan.md` に記載。生成器は `tools/phase4/gen_b_low.py`。
  - `build_b1f_ext.mcfunction`：1F北側（厨房② X41..51 / 厨房③ X53..63 / カフェ X65..77 / 倉庫 X84..87、廊下 Z-4..-1）と東側（売店 X70..87,Z1..10 / 書店 X70..87,Z12..23、廊下 X65..68）。MVP 1F 北壁 Z=0 に開口2か所（X43..44, X57..58）。
  - `build_b2f_ext.mcfunction`：2F北側（医務室 X41..55 / 書店 X57..67 / カフェ2F X69..77 / 倉庫）と東側（ATM＆両替 X70..87,Z1..11 / クリーニング X70..87,Z13..23）。MVP 2F の壁に開口3か所（X=54 Z20..22, Z=0 X57..59, X=64 Z10..12）。既存テスト客室は不変更。
  - `build_b3f.mcfunction`：3F全面（床78）。外周廊下＋東通路、中央にジム（X46..65）・更衣室ロッカー（X67..77）、北にランドリー・リネン室・備蓄庫、南にラウンジ・自販機・トイレ、東に仮眠ポッド8室。
  - `build_b4f.mcfunction`：4F全面（床85）。中央に社員レジデンス10室（廊下 Z-2..1）、北にシャワー室・ランドリー・リネン室、南にラウンジ・共用キッチン・倉庫、東に社員個室8室。
  - 共通階段室 `X84..87, Z-31..-22`（内部）。奇数階は南踊り場から北向き（X84..85）、偶数階は北踊り場から南向き（X86..87）。1F〜4Fは7ピッチ（階段6段＋踊り場）。4Fには5Fへ続く階段（Y86..91）も設置済み。
  - 照明は天井に `sea_lantern`。**ゲーム内確認は未実施**。
  - 静的検証：生成4ファイルのブロックID照合・tellraw JSON・行構文は `bad: 0`。MVP＋拡張＋D棟＋廊下を合成した簡易BFSで、1Fコンビニから 1F全室・階段・2F拡張全室・3F全室・4F全室（EVロビー起点）へ到達可能を確認。
  - 実行順：`build_b1f` → `build_b1f_ext` → `build_b2f` → `build_b2f_ext` → `build_b3f` → `build_b4f`（各 `/function corp_campus:...`）。
- **今回の追加（Step 3-3 / 3-4）**：
  - `mod/corp_campus/src/main/java/com/corpcampus/block/ElevatorBlock.java` を追加し、`CorpCampusMod.java` で `corp_campus:elevator_block` を登録。
  - 同一 X/Z 軸上の `elevator_block` を自動検出（`Y=32..270`、MVP `Y=48/56/64/71` 対応）。通常右クリックで上の階、スニーク右クリックで下の階へ移動＋到着チャイム＋フロア通知。
  - `resourcepack/corp_campus_rp/POLISH_CHECKLIST.md` を作成（Step 3-4 テクスチャ・サウンド割り当てチェックリスト）。
  - `.\gradlew.bat build` → **`BUILD SUCCESSFUL`**、`%APPDATA%\.minecraft\mods\corp_campus-0.1.0.jar` を最新版に更新済み。
- **今回の追加（Step 3-2・ユーザー確認済み）**：
  - `mod/corp_campus/src/main/java/com/corpcampus/block/ICCardReaderBlock.java` を追加し、`CorpCampusMod.java` で `corp_campus:ic_card_reader` を登録。
  - 仕様：`authorized`（赤/緑切替）、`required_role`（0..6、スニーク＋空手右クリックで変更）、ICカード右クリックで認証判定・音再生・レッドストーン出力（40tick自動復帰）。
  - `blockstates/`、`models/block/`（`ic_card_reader_off/on`）、`items/`、`lang/` を追加。
  - `.\gradlew.bat build` → **`BUILD SUCCESSFUL`**（26.3 では `player.sendSystemMessage` を使用）。
- **今回の追加（Step 3-1）**：
  - `mod/corp_campus/` に Fabric Mod（`modid: corp_campus`）の最小テンプレートを作成。
  - `build.gradle` / `settings.gradle` / `gradle.properties` / `fabric.mod.json` / `lang/(ja_jp|en_us).json` / `CorpCampusMod.java`（`corp_campus:test_block` と `corp_campus:test_item` を登録）。
  - JDK 25（`C:\Program Files\Microsoft\jdk-25.0.5.103-hotspot`）+ Gradle Wrapper（`gradle-9.9.4`）+ Fabric Loom `1.20.2` + Fabric Loader `0.20.1` + Fabric API `0.170.0+26.3` で **`BUILD SUCCESSFUL`** を確認。
- **今回の追加（Step 2-4・ユーザー確認済み）**：
  - `load.mcfunction`：新規スコアボード `cc_jail_timer`（収監タイマー）を追加・初期化。
  - `tick.mcfunction`：`corp_campus:security_tick` の毎tick呼び出しを追加。
  - `security_tick.mcfunction`：立入禁止扉 `(56,65,19)` 付近（`X:55..57, Y:65..67, Z:18..20`）に `cc_role <= 3` かつ未収監のプレイヤーが入ると `#global cc_alert = 2`・警告通知・`cc_jail_timer = 60`（3秒）をセット。60tick後に独房扉 `(15,49..50,49)` を施錠し `(12.5,49.0,50.5)` へ転送して `cc_jailed = 1`。監視室端末 `(16,57,48)` に近づくと `security_reset` を実行。
  - `security_reset.mcfunction`：警報（`#global cc_alert = 0`）・収監フラグ・タイマーを解除し、独房扉 `(15,49..50,49)` を開錠（手動コマンド `/function corp_campus:security_reset` でも実行可）。
  - **ゲーム内確認は未実施**（`/reload` → `give_card_0` → `(56,65,19)` 進入 → 3秒後転送 → `(16,57,48)` で解除）。
- **今回の追加（Step 2-3・POSカード必須化）**：
  - `pos_buy.mcfunction`：メインハンドにICカード（`paper[custom_data~{cc_card:true}]`）が無いと買えない。カードなしは「ICカードをメインハンドに持ってください」、カードありで残高不足は従来の残高不足メッセージ。
  - `door_tick.mcfunction`（`tick.mcfunction` から毎tick）：自動ドア（表玄関 `(40,65..67,11..13)`、コンビニ入口 `(45..47,65..67,8)`）はプレイヤーが近くにいる間だけ `light_blue_stained_glass` を空気に差し替え。
  - 権限判定（メインハンドのICカード + `cc_role`、近くにいる間だけ開く）：中央ゲート `(44,65..66,10..14)` Guest以上、食堂ゲート `(49,65..66,11..13)` Employee以上、厨房扉1 `(52,65..66,5)` Service以上、厨房扉2 `(53,65..66,8)` Service以上、客室扉 `(45,72..73,14)` Hotel Guest以上、D棟接続扉 `(24,49..50,45..47)` Security以上。
  - `door_deny.mcfunction`：権限なしで近づいたら低い音とアクションバー警告。`cc_door_cd`（新規スコアボード、`load` で作成）で40tickに1回だけ警告。
  - ゲートは `polished_blackstone_wall` ⇄ `air`、鉄扉は `iron_door` の `open=true/false` を `setblock` で切替（近くに権限者がいなくなると閉じる）。
  - **ゲーム内確認は未実施**。
- **今回の追加（Step 2-2）**：
  - `pos_register.mcfunction`（`tick.mcfunction` から毎tick呼び出し）：POSプレート `(45..47, 65, 2)` に乗った瞬間を `cc_pos_ready` タグで検知し、`pos_buy` を実行（一度降りるまで再購入しない）。
  - `pos_buy.mcfunction`：`cc_credit` が150以上なら150減算、`#global cc_log_seq` を+1、`rabbit_stew`（`custom_data={cc_bento:true,price:150}`、表示名「コンビニ弁当」）を付与、`block.note_block.pling` 再生、アクションバーに残高を表示。不足時は `block.note_block.bass` と残高不足メッセージ。
  - **ゲーム内確認は未実施**（`/reload` → POSプレート `(45..47,65,2)` に乗る）。
- **今回の追加（Step 2-1・ユーザー依頼）**：
  - `tick.mcfunction` + `data/minecraft/tags/function/tick.json`：常時暗視（`effect give @a minecraft:night_vision infinite 0 true` を毎tick）。
  - `load.mcfunction`：9個のスコアボード（`cc_role` / `cc_credit` / `cc_alert` / `cc_jailed` / `cc_time_phase` / `cc_floor` / `cc_room_id` / `cc_job_status` / `cc_log_seq`）を作成。プレイヤーの未設定値を0で初期化、全体値は偽プレイヤー `#global`（`cc_alert` / `cc_time_phase` / `cc_log_seq`）。
  - `give_card_0`〜`give_card_6`：`/function corp_campus:give_card_<rank>` で `cc_role` 設定、`cc_credit=1000`、`cc_jailed=0`、`custom_data` 付き ICカード（paper）を付与し、アクションバーに表示。
  - `status.mcfunction`：`/function corp_campus:status` で自分の rank / CR / jailed をアクションバー表示。
  - **ゲーム内確認は未実施**（`/reload` 後、`/function corp_campus:give_card_2`、`/function corp_campus:status`、暗視が付くか）。
- **実施した内容（Step 1-1〜1-4）**：
  - Git リポジトリを初期化（`main`）し、`origin` = `https://github.com/kiyoaki0218/minecraft-office.git` を登録。Phase 0 を初期コミット、Phase 1 をステップごとにコミット。
  - **Step 1-1** `build_b1f.mcfunction`：B棟1F（`X:40..64, Z:0..24, 床Y=64, 室内65..69, 天井70`）を Excel「B棟1F_Y64」の記号と1:1で生成（`/function corp_campus:build_b1f`）。
  - **Step 1-2** `build_b2f.mcfunction`：B棟2F（`床Y=71, 室内72..76, 天井77`）を「B棟2F_Y71」どおり生成（`/function corp_campus:build_b2f`）。EVシャフトは1Fと同座標で貫通。
  - **Step 1-3** `build_d_base.mcfunction`：D棟B1F監視室（`床Y=56`）とB2F牢屋（`床Y=48`）を生成。階段/保安EV（`X:10..12, Z:41..43`）は梯子シャフト `(11,49..60,42)` で往復可能（`/function corp_campus:build_d_base`）。
  - **Step 1-4** `build_corridor.mcfunction`：B棟EV最下部（`Y=48..63`、`X:43..46, Z:21..24`）とL字裏サービス廊下（南下 `X:43..46, Z:25..48` / 西進 `X:25..46, Z:45..48`、幅4・天井高4、`Y=48..53`）を生成し、D棟東扉 `(24,49..50,45..47)` に直結（`/function corp_campus:build_corridor`）。
- **変更・追加したファイル**：
  - `datapack/corp_campus/data/corp_campus/function/build_b1f.mcfunction`
  - `datapack/corp_campus/data/corp_campus/function/build_b2f.mcfunction`
  - `datapack/corp_campus/data/corp_campus/function/build_d_base.mcfunction`
  - `datapack/corp_campus/data/corp_campus/function/build_corridor.mcfunction`
  - `STATE.md`
- **完了判定の結果（静的検証 / コマンドシミュレータで確認）**：
  - 1-1：表玄関 `(40,65,12)` からコンビニ・中央ゲート手前・食堂・厨房・警報扉（立入禁止区画内も可）・EV乗り場/EVカゴ内まで通行可能。
  - 1-2：2F EV乗り場から客室扉 `(45,72,14)` 経由で客室内部・ベッド・デスクへ通行可能。西窓 `X=40, Z=3..11` は `tinted_glass`。将来区画（Z）には入れない。
  - 1-3：B1F監視室 → 梯子シャフト → B2F北側廊下 → 牢屋前室/独房/取調室/監視ブースまで通行可能。独房ロック扉 `(15,49,49)`、鉄格子 `X=15`、ガラス窓 `(15..18,49..51,45)`、モニター壁、遠隔端末 `(16,57,48)` を配置。
  - 1-4：EV最下部 `(44,49,22)` から廊下を通りD棟東扉・前室 `(23,49,46)` まで一直線に通行可能。
  - **未実施**：Minecraft 実機での `/reload` と各 `function` 実行、目視確認（下記コマンドをユーザーが実行して確認）。
- **設計図からの補正（4点。ゲーム内で位置を確認のこと）**：
  1. B棟1F：厨房扉 `(52,5)` の前にあった `W` 壁 `(51,5)` を `Y=65..67` だけ開口。
  2. B棟1F：警報扉 `(56,19)` の先 `(57,19)` が `S` 壁だったため `Y=65..67` を開口（扉 `A` は西向き）。
  3. D棟B2F：シャフト前室 `(13,44)` が行き止まりのため、保安扉 `(14,49..50,44)` を追加。
  4. D棟B2F：`Z=45` の壁が北側廊下と南側区画を分断していたため、保安扉 `(19,49..50,45)` を追加。
- **未解決の課題・注意点**：
  - **Minecraft 26.3 のゲームルール名（snake_case）**：`setup_world.mcfunction` の旧名 `doDaylightCycle` 等が構文エラーになり関数ごと読み込まれなかったため、`advance_time` / `advance_weather` / `spawn_mobs` / `block_drops` / `keep_inventory` に修正した。新規mcfunctionでは旧キャメルケース名を使わないこと。
  - 1F/2FのEVは各階床スラブがそのまま残る。EVの実際の上下移動は Phase 3 `Step 3-3`（Mod）で置換。
  - ICゲート `C` は `polished_blackstone_wall` の仮置き（通行不可）。Phase 2 `Step 2-3` で権限判定に置換。
  - 搬入・配膳の詰め物は最小限（1ブロック小物）。見た目の調整は Step 3-4 で実施。
  - ローカルに未pushのコミットがある（`8cca585`、`8884e7f`、Step 2-1 のコミット）。push はユーザーが `git push` で行う。
- **概要ビジュアル**：プロジェクト直下に `CAMPUS_MAP.html`（現在の地図・高さ・フロア・機能・コマンド早見。単一HTML、ブラウザで開ける）を追加。今後書き足して更新する。
- **次のAIへの1行指示**：
  - ユーザーが実機確認した結果を受けて、Step 4-7（RP Tier A/B）または Step S-3、Phase 5 に進んでください。

---

## 3. 既知のバグ・要調整メモ

- **既知のバグ・要調整メモ**：
  - 2026-12-28：`build_b3f`〜`build_b15f` を再実行すると、床と室内の `fill` が EV シャフト `X43..46, Z21..24` も上書きするため、`build_elevator` で置いた停車ブロック（3F〜15F）とシャフトが消える。フロアを再建築したら **必ず最後に `/function corp_campus:build_elevator` を再実行**する（1F/2F/B1F/B2Fは残るため「途中の階からEVが無い」状態になる）。
  - 2026-12-28：Mod の jar（`%APPDATA%\.minecraft\mods\corp_campus-0.1.0.jar`）はワールド内 `/reload` では読み直されない。新しい EV UI を使うには **Minecraft を完全に終了して再起動**する。
  - 2026-12-26：`setup_world` が `/function` の候補に出ない・無効な関数になる → 原因は 26.3 でゲームルール名がリネーム済みだったこと（1行でも解析エラーがあると関数ファイル全体が読み込まれない）。新名に修正し `/reload` で復旧。
  - 2026-12-26：`build_b1f` が `/function` の候補に出ない → ログで原因判明：`minecraft:spruce_carpet` は存在しないブロックID（カーペットは色名のみ、木材名は不可）。`minecraft:brown_carpet` へ全置換して修正。仕様書 `corporate_campus_mvp_spec.md` の記号 `J` の記載も `spruce_carpet` だが、正しくは色付きカーペット。
  - 全mcfunctionのブロックIDを実機 26.4.1 の jar（blockstates / loot_table/blocks）と照合済み：不明IDは上記のみ。
  - 2026-12-26：ICカードのアイテム名が引用符付きのJSON文字列のまま表示された → `item_name='{"text":...}'` のJSON文字列形式は文字として扱われる。SNBTのコンポーネント `item_name={text:"...",color:"...",italic:false}` に修正（give_card_0..6 と pos_buy の弁当）。
  - 2026-12-27：Step 4-1 は静的検証のみ。実機での階段の向き・見た目・MVP壁開口の通り具合は未確認。
  - 2026-12-27：Step 4-1 の生成物は 3F/4F が MVP の上に載る（Y78以上）。既存MVPの天井Y77・屋根は壊していない。
  - 2026-12-26：POS決済が動かない → `pos_register` の `heavy_weighted_pressure_plate[powered=true]` が解析エラー（26.4 では `powered` プロパティが無い）。プロパティを外し、足元のブロック種類だけで判定するように修正。
  - 2026-12-27：Step 4-2 のシェル天井位置の誤り（Y96に天井→階段が塞がる）と `floor_layout`/`stairwell6` の順序（階段室扉が壁で埋まる）を修正し、BFSで5F〜15F到達を確認。
  - 2026-12-27：業務J3のCP1プレートを受付動線上の表玄関 (42,65,12) からB棟1F EVロビー (44,65,18) へ移動（入口通過のたびに「未受注」表示が出るのを回避）。
  - 2026-12-27：Step 4-2〜4-4 は静的検証のみ。実機での階段接続・ホテル受付/扉・D棟・時間帯/照明・業務クエストは未確認。
  - 2026-12-27：`build_job_plates` 後に低い音符音が連続し、カード持ちで所持金が増えるバグ → `job_tick` / `hotel_tick` のプレート判定が `as @a[tag=...] at @s if block <固定座標>` だったため、タグ持ちの全プレイヤーが場所に関係なく毎tick反応していた。判定をプレートのマスにいるプレイヤーだけ（`@a[x=..,y=..,z=..,dx=0,dy=0,dz=0,tag=...] if block ...`）に修正。
  - 2026-12-27：B棟1F・2FのZプラス側の壁が3F以降（Z=32）より8マス手前（Z=24）にあり、壁が欠けていた → `tools/phase4/gen_b_low.py` に南側拡張（`X40..88, Z25..32`、南廊下 Z25..26＋部屋3室 Z28..31、東廊下 Z=24 の開口 X65..68）を追加し `build_b1f_ext` / `build_b2f_ext` を再生成。
  - 2026-12-27：ホテルの感圧板（5F受付）を踏むとコンビニ弁当も購入される → `pos_register.mcfunction` が足元の感圧プレートの種類だけで判定していたため、全世界の感圧プレートで発火していた。POSプレートのマス（`X45..47, Y65, Z2`）にいるプレイヤーだけを対象にするよう修正。
  - 2026-12-27：確定仕様（`docs/corporate_campus_resolution_spec.md`）に合わせてホテルの部屋割りを変更：5F 501..506は全室スタンダード、6F〜13FはX01〜X09スタンダード（9室）・X10〜X12西側スイート（3室：北西X41..51 / 南西X41..53 / 中央西X46..55）。客室扉は「部屋ID一致のHotel Guest以上」に加えて「Security（4）以上＋ICカード」でも開くように変更（`hotel_doors.mcfunction` 再生成、`tools/phase4/gen_b_hotel.py`・`gen_hotel_dp.py` 更新、`hotel_rooms.json` 更新）。
  - 実機確認時に「発生場所 / 現象 / 再現手順」を追記する。

---

## 4. ステップ履歴（最新を上に1行ずつ追記）

| 日付 | Step | 担当AI | 結果 | ひとことメモ |
| :--- | :--- | :--- | :--- | :--- |
| 2026-12-28 | 次世代化計画統合 | Kiro | 完了 | corp_campus.html / evolution_tracker.xlsx / evolution_plan.md を受領。Phase A〜D をロードマップに組み込み、decisions.md・STATE.md・CAMPUS_MAP.html・AGENTS.md を更新 |
| 2026-12-28 | Step 4-6 | Freebuff | 実装済み（静的検証OK） | 契約期限24,000tick・D2ロック7扉統一・ロックダウン（扉/赤灯/サイレン）・cc_light化796灯。実機確認待ち |
| 2026-12-28 | Step 4-5 | Freebuff | 実装済み（静的検証OK） | B棟EVシャフト3F〜15F延伸＋全17停（Y48..152）。実機確認待ち |
| 2026-12-28 | 追加修正 | Freebuff | 実装済み（ModビルドOK・静的検証OK） | 看板の文字欠け修正・鉄ドア開閉音・階段の1段段差修正（B/D棟）・EV階名表示と専用選択画面。実機確認待ち |
| 2026-12-27 | Step 4-4 | Freebuff | 実装済み（静的検証OK） | 時間帯サイクル（5分/フェーズ）・廊下照明420灯切替・業務クエスト3種（300/350/400 CR）。実機確認待ち |
| 2026-12-27 | Step 4-3 | Freebuff | 実装済み（静的検証OK） | D棟地上1F〜3F＋地下B1F/B2F拡張＋脱出サイロ＋保安扉7か所。実機確認待ち |
| 2026-12-27 | Step 4-2 | Freebuff | 実装済み（静的検証OK） | B棟5F〜15F（6ピッチ）ホテル102室・スパ・レストラン＋予約/鍵関数。実機確認待ち |
| 2026-12-27 | Step 4-1 | Freebuff | 完了（ユーザー目視確認済み） | B棟1F〜4Fフル拡張のmcfunction4本＋生成器＋レイアウト計画 |
| 2026-12-27 | Step 3-3 / 3-4 | Antigravity | 完了 | ElevatorBlock実装・ポリッシュチェックリスト作成・ビルド＆mods反映完了 |
| 2026-12-27 | Step 3-2 | Antigravity | 完了 | ICCardReaderBlock実装・`BUILD SUCCESSFUL`（ユーザー確認済み） |
| 2026-12-27 | Step 3-1 | Antigravity | 完了 | mod/corp_campus/ 最小Fabric Modテンプレート作成（JDK 21/Gradle未導入） |
| 2026-12-27 | Step 2-4 | Antigravity | 完了 | 不法侵入警報→60tick後収監→監視室端末/コマンド解除を実装（ユーザー確認済み） |
| 2026-12-26 | Step 1-1〜1-4 | Freebuff | 完了 | build_b1f / build_b2f / build_d_base / build_corridor 生成、静的動線検証すべてOK |
| 2026-12-26 | Git初期設定 | Freebuff | 完了 | git init (main)・origin登録・Phase 0 / Phase 1 コミット（pushは未実行） |
| 2026-12-26 | Step 0-1〜0-3 | Antigravity | 完了 | フォルダ構成・setup_world・mark_campus・RP骨格を作成 |
| 2026-12-26 | 準備 | Gemini | 完了 | 全構想MD・Excel2冊・AGENTS.md・STATE.md 作成 |

- **担当AI**：Buffy（警報音不具合修正）
- **更新日**：2026-12-28
  - **警報音が鳴らないバグ修正**:
    - **原因**: `sfx.siren_loop` / `voice.alert_on` が `minecraft:event.raid.horn` を `type=event` で参照していた。バニラの `event.raid.horn` は volume=0.01 のため実効音量が 0.01 倍になり無音同然だった。
    - **修正**: バニラの `raidhorn_01.ogg` / `raidhorn_02.ogg` を `resourcepack/corp_campus_rp/assets/corp_campus/sounds/event/raid/` に同梱し、`sounds.json` を `type=file` 参照（volume 1.0 / 0.8）に変更。`gen_security.py` の `lockdown_tick` を `cc_alert=2` の間 `as @a at @s` で約7秒周期ループ再生に統一、`alert_on`/`alert_off` も各プレイヤー位置で再生。`check_phase_a.py` は名前空間付き/デフォルト名前空間の raidhorn ファイル参照の両方を許容するよう修正。
    - **検証**: `tools/phase_a/check_phase_a.py` OK。ワールド `saves/検証/datapacks/corp_campus` と `%APPDATA%\.minecraft\resourcepacks\corp_campus_rp` に同期済み（Mod jar 変更なし）。
    - **実機確認依頼**: `/reload` 後、`/function corp_campus:time_set_9` でロックダウンしサイレンが約7秒周期で持続的に聞こえること、`/function corp_campus:time_set_0` で停止することを確認。
