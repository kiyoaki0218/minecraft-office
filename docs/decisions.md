# 設計判断・方針変更ログ（decisions.md）

仕様の矛盾解決や方針変更を行った際は、必ずこのファイルに「日付・決定内容・理由」を追記する。

## 判断履歴

| 日付 | 決定内容 | 理由 |
| :--- | :--- | :--- |
| 2026-12-26 | 対象環境を Minecraft Java **26.3 + Fabric** に確定 | 軽量で最新バージョンへの追従が早く、自社オリジナルシステム中心で開発するため |
| 2026-12-26 | MVP建築の動線補正4点を適用（B棟1F厨房扉 `(51,5)`・警報扉 `(57,19)` 開口、D棟B2F保安扉 `(14,49..50,44)`・`(19,49..50,45)` 追加） | 設計図どおりだと行き止まりや壁分断が発生し、徒歩検証ルートが通らないため |
| 2026-12-26 | ゲームルール名を snake_case（`advance_time` 等）に統一し、`spruce_carpet` → `brown_carpet`、`powered` プロパティ判定削除を実施 | Minecraft 26.3/26.4 で解析エラーとなり `.mcfunction` が読み込まれなかったため |
| 2026-12-27 | Mod開発環境を **JDK 25 + Gradle 9.9.4 + Fabric Loom 1.20.2**（Yarn マッピング不要）に確定 | Minecraft 26.3 の Fabric 公式構成に合わせ、難読化解除後のAPIでビルドするため |
| 2026-12-27 | 26.4.1 検証ワールドを 26.3 側へ移植し、消失した建築物は DataPack（`build_b1f`〜`build_corridor`）の再実行で再構築 | ダウングレードによるブロック消失を安全に解消し、同一環境で Mod 検証を続けるため |
| 2026-12-27 | エレベーター操作を 1階ずつの上下移動から **クリック選択式フロアメニュー（UI）** へ改良 | 複数フロア（B2F〜15F）を往復する際に 1階ずつ操作するのが不便なため |
| 2026-12-28 | 東北スカイブリッジの接続位置を旧 `Y=100, Z=-40..-32` から **`B6F(Y=98)`・`Z=-24..-21`（推奨）** に変更 | `corporate_campus_bd_expansion_blueprint.xlsx` の B6F 610号室回避方針とマスター設計書・`CAMPUS_MAP.html` を同期するため |
| 2026-12-28 | `corporate_campus_bd_expansion_blueprint.xlsx` の整合表記を統一（EV壁 `E:10` 内訳、`D-LADDER` 通し `Y=49..64`、客室 `H` 後日装飾、D棟B2F盤・モニター検討案、`d_door_tick` 連携） | Excel・設計書・実装間の認識ズレを防ぎ、後続ステップで迷わないようにするため |
| 2026-12-28 | 設計書（`.md` / `.xlsx`）変更時に **`CAMPUS_MAP.html` もセットで同期更新** し、各セクションに更新日・整合性チェックを明記する運用ルールを制定 | 全体マップの表記陳腐化（例：EV `※2Fまで` の残り）を防止するため |
| 2026-12-28 | **Markdown 執筆ルール（markdownlint 標準準拠）** を `AGENTS.md` に制定し、既存 `.md` 全件に一括適用 | エディター上での表示崩れをなくし、全AIで記述品質を統一するため |
| 2026-12-28 | 仕様の矛盾解決・方針変更時に **`docs/decisions.md`** へ『日付・決定内容・理由』を追記する運用ルールを制定 | 判断の背景を後から追跡可能にし、AI間の引き継ぎ漏れを防ぐため |
| 2026-12-28 | `corporate_campus_bd_expansion_blueprint.xlsx` を `phase4_layout_plan.md` 準拠の最新版へ差し替え、設計図は建築側ではなく現状実装に合わせて同期する方針に確定（建築側の作り直しは不要） | 図面と実装の差異を解消し、B5F/B6F間取り・EV西口・階段40マス・D棟B2F独房/EV-01・サイロ・東北スカイブリッジY98を一致させることで、大規模な再建築（6〜9ステップ）を回避できるため |
| 2026-12-28 | Step 4-6 を実装: ホテル契約期限は `cc_room_expire` 24,000 tick で自動解放（一括解除コマンド付き）、D2ロック7扉は `gen_security.py` の登録リストとマーカー `cc_d2_lock` で統一管理、非常事態(9)は `lockdown_start/end/tick` で扉・シャッター閉鎖＋赤色警戒灯＋サイレン、照明は `cc_light` マーカー entity 方式（全796灯、座標ハードコードなし）へ移行 | 仕様書の課題4・7・11・12をまとめて解消し、将来のフロア追加時もマーカー再配置だけで照明・ロック管理を拡張できるようにするため |
| 2026-12-28 | 次世代化3点セット（`corp_campus.html`・`blueprint/corp_campus_evolution_tracker.xlsx`・`docs/corp_campus_evolution_plan.md`）を新設し、Phase 4 完了後の実装フェーズを **Phase A〜D** の4段階に正式化。Phase A = RP/HUD（テクスチャ・音・HUD）、Phase B = 電源・監査ログ、Phase C = 信用スコア・NPC・専用UI、Phase D = 建築仕上げ・全棟統合 | 次世代化構想（脱マイクラビジョン）を実行計画レベルに落とし込み、AI間で共有・追跡できる状態にするため |
| 2026-12-28 | Phase A を実装: アイテム表示は `minecraft:select`（`minecraft:custom_model_data` の strings index 0）でバニラ `paper` / `rabbit_stew` を差し替え（fallback はバニラ）、ICカード役職7種の表示IDを `ic_card_guest/emp/service/hotel/sec/exec/admin` に統一、`sounds.json` は17IDを `"type": "event"` でバニラ音へ仮割当、HUDフロア名は `ElevatorBlock.FLOOR_HEIGHTS` と Y 座標から算出、Mod のブロックテクスチャは RP 無効時フォールバックとして jar にも同梱 | 既存のアイテムID・MVP座標を壊さずにテクスチャと効果音を有効化し、音源ファイル（.ogg）や RP なしでも欠落しない構成にするため |
| 2026-12-28 | Phase A 不具合修正: HUD の `cc_credit` / `cc_time_phase` / `cc_alert` / `cc_lockdown` は非表示スコアボードでバニラ配信されないため **Mod カスタムパケット `status_sync`（サーバー→クライアント）で同期**、旧 IC カード（`custom_model_data` なし）は **Mod のサーバーtickで `role_level` から `CustomModelData` を自動補完**、`give_card_0..6` の `]` 構文ミス修正、D2ロック関数の大文字 ID を小文字へ改名、`pack.mcmeta` を 26.3 必須の `min_format` / `max_format` 形式へ更新 | 実機ログで判明した「HUD が朝/CR0のまま」「`give_card_*` 消失」「既存ICカードが紙表示」「D2ロック関数の無効パス」を、既存MVP座標・アイテムID・Phase A の表示経路を維持したまま解消するため |
| 2026-12-28 | 警報・ロックダウンのサイレン修正: `lockdown_tick` は `cc_alert=2` の間、全プレイヤー位置（`as @a at @s`）で `corp_campus:sfx.siren_loop` を約7秒周期（140tick）にループ再生し続ける方式へ変更。`lockdown_start/end`・`security_tick`・`security_reset` の通知音も各プレイヤー位置で再生するよう修正し、`sfx.siren_loop` の音量を 0.45→0.7 へ引き上げ | ティック実行の `playsound ... @a ~ ~ ~ 1.0` はワールドスポーン基準になり音量1.0＝16ブロック以内にしか届かず聞こえなかったため。不法侵入警報（`cc_alert=2`）とロックダウンの両方で、解除まで永続的にサイレンが鳴る仕様に合わせる |
| 2026-12-28 | ICカードテクスチャ未反映の原因は ResourcePack 未読み込み（`Reloading ResourceManager` に `file/corp_campus_rp` なし・全 `corp_campus:*` 音が unknown）。旧 `pack.mcmeta` 非互換時に `incompatibleResourcePacks` へ入り、互換化後の起動でバニラが互換リストから外す際に選択セットへ再追加しない挙動が原因。コード変更は不要で、`options.txt` の `incompatibleResourcePacks` は空になったため再起動でRPが読み込まれる | RP・Mod・DPの実装は26.3仕様に適合しており、環境側の読み込み状態のみが原因と切り分けられたため |
