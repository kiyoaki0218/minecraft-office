# STATE.md — 現在の進捗・AI引き継ぎバトン

> **運用ルール**：各AIは作業終了時に必ず「1. 現在地」と「2. 最新引き継ぎ」を上書き更新してください。  
> 次に別のAIへバトンを渡すときは、**「まず `AGENTS.md` と `STATE.md` を読んで、記載された次のステップだけ進めてください」** と伝えればOKです。

---

## 1. 現在地

| 項目 | 現在の状態 |
| :--- | :--- |
| **対象環境** | Minecraft Java **26.3** + **Fabric** |
| **現在のフェーズ** | Phase 2 進行中（Phase 0・1 完了） |
| **直近で完了したStep** | **`Step 2-3`：自動ドア＆権限扉の簡易判定（cc_role + ICカード所持）** |
| **次に着手するStep** | **`Step 2-4`：不法侵入警報 → 独房収監 → 監視室での解除ループ** |
| **最新Gitコミット** | `feat: Step 2-3 automatic doors and role-based door check` |
| **ワールド起動・動作状況** | Step 2-2（POS決済）はユーザーが動作確認済み（修正後）。Step 2-3 と POSのカード所持必須化は未確認 |

---

## 2. 最新引き継ぎ（AIが毎回更新）

- **担当AI**：Freebuff
- **更新日**：2026-12-26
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
- **次のAIへの1行指示**：
  - `docs/corporate_campus_master_spec.md` の `Step 2-4`（立入禁止扉 `(56,65,19)` での `cc_role < 4` 侵入検知→`cc_alert=2`→60tick後に `(12,49,50)` へ転送して `cc_jailed=1`→監視室端末 `(16,57,48)` でリセットと独房扉 `(15,49,49)` 開錠）だけを実装してください。

---

## 3. 既知のバグ・要調整メモ

- **既知のバグ・要調整メモ**：
  - 2026-12-26：`setup_world` が `/function` の候補に出ない・無効な関数になる → 原因は 26.3 でゲームルール名がリネーム済みだったこと（1行でも解析エラーがあると関数ファイル全体が読み込まれない）。新名に修正し `/reload` で復旧。
  - 2026-12-26：`build_b1f` が `/function` の候補に出ない → ログで原因判明：`minecraft:spruce_carpet` は存在しないブロックID（カーペットは色名のみ、木材名は不可）。`minecraft:brown_carpet` へ全置換して修正。仕様書 `corporate_campus_mvp_spec.md` の記号 `J` の記載も `spruce_carpet` だが、正しくは色付きカーペット。
  - 全mcfunctionのブロックIDを実機 26.4.1 の jar（blockstates / loot_table/blocks）と照合済み：不明IDは上記のみ。
  - 2026-12-26：ICカードのアイテム名が引用符付きのJSON文字列のまま表示された → `item_name='{"text":...}'` のJSON文字列形式は文字として扱われる。SNBTのコンポーネント `item_name={text:"...",color:"...",italic:false}` に修正（give_card_0..6 と pos_buy の弁当）。
  - 2026-12-26：POS決済が動かない → `pos_register` の `heavy_weighted_pressure_plate[powered=true]` が解析エラー（26.4 では `powered` プロパティが無い）。プロパティを外し、足元のブロック種類だけで判定するように修正。
  - 実機確認時に「発生場所 / 現象 / 再現手順」を追記する。

---

## 4. ステップ履歴（最新を上に1行ずつ追記）

| 日付 | Step | 担当AI | 結果 | ひとことメモ |
| :--- | :--- | :--- | :--- | :--- |
| 2026-12-26 | Step 1-1〜1-4 | Freebuff | 完了 | build_b1f / build_b2f / build_d_base / build_corridor 生成、静的動線検証すべてOK |
| 2026-12-26 | Git初期設定 | Freebuff | 完了 | git init (main)・origin登録・Phase 0 / Phase 1 コミット（pushは未実行） |
| 2026-12-26 | Step 0-1〜0-3 | Antigravity | 完了 | フォルダ構成・setup_world・mark_campus・RP骨格を作成 |
| 2026-12-26 | 準備 | Gemini | 完了 | 全構想MD・Excel2冊・AGENTS.md・STATE.md 作成 |
