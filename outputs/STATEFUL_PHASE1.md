# STATEFUL Phase 1: 対戦コア実装

作業日: 2026-11-27。Minecraft Java 26.2 / Fabric Loader 0.19.3 / Java25。既存Spell Engine・RPG Series・WorldEditを維持。Phase 1のための追加MODや独自HUDは作成していない。

## 配置と保護

- 編集元: `/Users/motok/Documents/Codex/2026-11-23/st/outputs/stateful_phase1`
- 配置した専用テストワールド: `/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/saves/STATEFUL_PHASE1_20261127`
- 元stateful・config・mods・起動設定・Phase0ワールドのバックアップ: `/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/phase1-20261127-130210`

本番statefulにはPhase1パックを入れていない。既存のPhase0ワールドとパックも保持。Phase1パックはPhase0の手動function・独自スキルを含む統合版であり、同じワールドへPhase0パックと重ねて入れない。自動load/tickはPhase1だけを起動し、Phase0の自動kit・BOT・actionbarは動かさない。Phase0テストは待機中に明示実行する。

バックアップはAPFSのcopy-on-writeクローンを活用。最初のコピーは空き容量不足で失敗したため、その未完成コピーのみ除去し再作成。調査用にダウンロード済みのBlenderアニメーション原稿99MBを検証済みZIP（work/phase1/spellengine-animation-sources.zip）へ圧縮して空き領域も確保した。Minecraftの地形・建築・無関係なファイルは削除していない。

## ファイル構成

- `data/stateful/function/game/`: 状態、開始終了、tick、死亡検知、チケットAPI
- `team/`: 参加・離脱・入れ替えと所持品チェック
- `session/`: 観戦、死亡待機、復活、再接続・古い試合の解除
- `champion/`: 仮共通装備の支給と回収。将来のロードアウト入口
- `field/`: 4地点の登録と次元対応テレポート
- `ui/`: title・actionbar・bossbar
- `combat/`: 試合エンティティの識別・安全な回収フック
- `config/`: 初期値・変更適用
- `admin/`: ヘルプ
- `test/`: Phase0の既存検証機能。`test/phase1/`はPhase1のBOT・自動試験
- `data/stateful/spell/phase1/{bolt,heal}.json`: 試合用スキルID。元jarの定義は変更しない
- `data/stateful/loot_table/internal/profile.json`: 名前簿作成用。空の一時スロットへ本人プロフィールの頭を作り、名前を読み取って直ちに除去

## 状態遷移

`#state sf1_rt`: 0 IDLE → 1 PREPARATION → 2 COUNTDOWN → 3 RUNNING → 4 FINISHED → 5 RESETTING → 0 IDLE。

PREPARATIONとRESETTINGは同一function内で完了する短い状態。startはIDLEでしか実行できず、finishはCOUNTDOWN/RUNNINGでしか実行できない。設定地点不足・チーム人数不正・所持品ありならIDLEのまま開始を拒否。中断stopは勝者なしでFINISHEDへ。resetは試合中でも安全な中止・解除として使える。

死亡処理はRUNNING限定。COUNTDOWN中の死亡記録はRUNNING移行時の基準値へ取り込み、チケットから引かない。

## 初期ルールと設定

初期値は各30チケット、死亡-1、復活8秒、試合1200秒、開始5秒、各3人、test_mode=0。`stateful:config` storageの`values`が唯一の実行時設定。`config/defaults`は初期化用、pack直下defaults.jsonは同じ初期値の参照用。

待機中に以下で変更する。

```mcfunction
/function stateful:config/set {key:"tickets",value:30}
/function stateful:config/set {key:"death_penalty",value:1}
/function stateful:config/set {key:"respawn_seconds",value:8}
/function stateful:config/set {key:"time_seconds",value:1200}
/function stateful:config/set {key:"countdown_seconds",value:5}
/function stateful:config/set {key:"team_size",value:3}
```

`/data modify storage stateful:config values.<key> set value <整数>` → `/function stateful:config/apply`でもよい。設定変更はIDLEのみ。0以下の通常数値は1に補正。tickは20TPS基準で、サーバーが重い場合の実時間とMinecraftの進行時間は異なる。

テストモードは `/function stateful:test/phase1/test_mode`。合計1人以上・各チーム人数上限以内なら開始可能で、片側0人も許可。通常モードへ戻すのは`normal_mode`。テストワールドは検証後もテストモードで利用できるが、配布パックの初期値は通常3vs3モード。

## 管理コマンドと操作

初回: `/function stateful:game/setup`。

4地点それぞれへ立ち、以下を実行する。座標・向き・次元がstorageに保存され、ワールド再起動後も維持する。試合中は変更不可。

```mcfunction
/function stateful:field/set_red_spawn
/function stateful:field/set_blue_spawn
/function stateful:field/set_lobby
/function stateful:field/set_spectator
```

各プレイヤーは**私物・防具・オフハンドをチェスト等へ保管し、状態効果なし**で参加する。この実装は私物を消してキットに置き換えない。参加時に外部チーム所属なら、本人または管理者が先に外部チームを解除する。

```mcfunction
/function stateful:team/join_red
/function stateful:team/join_blue
/function stateful:team/swap
/function stateful:team/leave
```

team/swapは本人を逆チームへ移す。移動先が満員なら拒否。全員を一括交換するコマンドではない。参加/離脱/変更はIDLE限定。参加人数はオンラインの登録済みプレイヤーを数える。

```mcfunction
/function stateful:game/start
/function stateful:game/stop
/function stateful:game/reset
/function stateful:game/status
/function stateful:admin/help
```

functionは管理権限を持つ利用者の操作入口。非OP向けの参加GUIやtriggerは今回は作らず、管理者が `execute as <対象> at @s run function stateful:team/join_red` などで代理登録できる。

開始後は参加者がadventure、非参加者はspectator。復活待機中もspectator。未所属者・途中参加者は戦闘に参加できない。Spell EngineのSpellExecutionがspectatorをサーバー側で拒否することもソース確認済み。観戦者の元のゲームモードは保存しreset時に復元する。ゲーム専用ワールド運用が前提であり、同じワールド内で建築中の非参加者も試合中は観戦へ移る。

## チケット・死亡・再接続

チケットは`stateful:RED / stateful:BLUE sf1_tickets`（画面上の表示名はRED/BLUE）。deathCount基準の`sf1_dead`と処理済み`sf1_seen`を照合。差分だけをチケットの変更待ちキューへ加える。全参加者を同tickに処理した後で両チームの増減を適用、下限0へ丸め、その後で勝敗を判定する。同tickで両方0は引き分け。

名簿には実プレイヤーのプロフィールから読み取った名前・UUID・側を記録する。コアの対象は固定名ではない。オフラインでもscoreboardの名前をマクロで参照できるので、死亡直後に切断した対象のdeathCountも検出する。死亡処理済みカーソルを直ちに更新して二重減少を防ぐ。

`#epoch sf1_rt`が試合番号。参加者は`sf1_epoch`に開始時の番号を持つ。再接続時に同じ試合なら所属・復活待機を継続。復活期限はサーバーtickの絶対値で保存するため、**切断中もサーバーが進行していれば待機時間は進む**。再接続で8秒へリセットしない。resetや新試合で番号が変わった参加者は古い装備・待機・状態を解除してロビーへ戻す。古い参加者を新試合へ自動登録しない。

初回名簿作成は空のhotbar.8を一時利用する。開始直前に全参加者の所持品を再チェックし、1人でも私物を持っていれば開始しない。この手順により空のスロットへ本人頭を生成でき、元のアイテムを上書きしない。

外部の拠点等からは以下を利用する。RUNNING以外なら拒否し、次のtickで死亡分とまとめて判定する。

```mcfunction
/function stateful:game/tickets/red {amount:-1}
/function stateful:game/tickets/blue {amount:5}
```

## 復活・共通キット

死亡時にspectatorへ移し観戦地点へ。8秒の残りをactionbarへ表示。実際の死体からの再生成はバニラのimmediate_respawnを使用し、その後にチーム地点への移動・adventure化・HP/空腹回復・キット復元を行う。試合終了後は復活しない。

仮キットは鉄剣、bolt用木剣、heal用石剣、鉄チェスト・鉄ブーツ。spell_containerはCONTAINEDで1アイテム1スキル。cost/CDはPhase0複製を使用。装備は`stateful_match:1b`マーカー付きで回収対象を限定する。防具に無関係な物があれば上書きしない。通常攻撃・魔法のバランス調整は今回の対象外。

`champion/loadout` と `champion/clear` が将来のチャンピオンごとの入口。今回、新しい基礎属性の変更は追加していない。clearは将来用の`stateful:match`修正値のみを除去し、他MODやPhase0の修正値・baseを上書きしない。

## 表示

sidebarにRED/BLUEのチケット、bossbarに残り秒数、チーム名色、titleに開始カウント・勝者、subtitleに本人の勝敗。復活時だけactionbarを使い、通常戦闘時にSpell Engineの表示を常時上書きしない。本人HPはバニラのハート表示、相手HPは既存Neat＋目盛り追加MODを維持。

## リセットとエンティティ保護

参加者のマーカー付きアイテム、復活待機、試合用属性修正値、状態効果、Spell Engine CDを解除。元のゲームモードへ戻す。登録チームと4地点・設定値は次試合用に保持する。退会はteam/leaveで明示する。deathCountの統計自体は過去の記録を壊さず、処理済み基準値として再利用する。

keep_inventory / immediate_respawn / pvpは開始時に値を保存し、resetで戻す。次の試合まではFINISHEDの観戦状態を維持し、resetを実行してIDLEへ戻す。

広域の`kill @e`や無関係なアイテム全削除は使わない。今回の試合用boltだけをIDと発射者で識別し、`sf1_entity`タグ・試合番号を付けて回収。投下された試合アイテムもcustom_dataで限定する。召喚物・設置魔法は今回の共通キットに含めない。将来追加する場合は生成直後の明示した対象を `execute as <生成物> run function stateful:combat/register_entity` で登録する。別MODの無関係な召喚物を推測で全削除しない。

ロード済みの通常3次元を処理。登録済み生成物がアンロードしていた場合は、再ロード後に試合番号や待機時の回収処理で除去する。独自追加次元を使う場合はcombatの次元リストを拡張する。

## Phase0と区別する事項

Phase0の一般的なFF・全スキル使用・相手HPバー・目盛り表示はユーザー確認済み。スキル単位の被弾詠唱中断、全効果の個別FF、毒付与後のチーム変更、任意召喚物のFF、全属性の定量比較、各クライアントの通信・6人負荷等はPhase0から残っている。Phase1の試合進行試験に合格しても、これらを合格扱いにしない。

## 試験方法と結果

一時的な専用サーバーを `work/phase1/server/` に作成し、127.0.0.1:25576だけへバインド。現在の26.2クライアント同梱サーバークラスと同じFabric Loader・既存の共通MODを用い、Neatと目盛りMODはクライアント専用のため除外。既存プロファイルや本番ワールドをサーバーの保存先にはしない。テスト用BOTはCarpetを使う。固定のSF1_*名はテスト専用コードに限定する。

試験ログと個別結果は末尾へ追記する。実行していない条件は未検証とする。

## 既知の制約・今後

- 私物・既存状態効果の完全なスナップショット復元はせず、参加時/開始時の空インベントリ契約で私物を保護する。将来は専用ロビーの保管UI等を追加できる。
- 途中参加のチャンピオン選択、降参、切断の敗北猶予・人数不足による中断は未実装。参加者が落ちても時計は進む。
- カウントダウン中・試合中にコマンド権限を持つ管理者が意図的に他システムを書き換えることまで防ぐサンドボックスではない。
- 設定変更は管理コマンドの正しい整数値を前提とする。異常な巨大値は避ける。
- 非OP参加UI、チャンピオン、占領、中立ボス、経済、地形破壊復元は未実装。
- 真の6人クライアントでのHUD・死亡画面・実時間負荷の最終確認は別に必要。

## 参考

既存 STATEFUL_PHASE0.md、STATEFUL_SKILLS.md、STATEFUL_MOD_REQUIREMENTS.md、STATEFUL_HP_BAR.md。
ローカルMinecraft 26.2のGameRules、ExecuteCommand、FillPlayerHead、ItemEntity等のクラスをjavapで確認し、未確認の旧版コマンドを混在させない。Spell Engineは固定ソース版 d3cba71b726c6fcfb129969f7eeb679faa5ee8ed のSpellExecution、SpellProjectile、SpellEngineCommandsを参照。

## 1人での操作例（専用テストワールド）

この作業で作成したテストワールドは4地点登録済み。次の順で試せる。

```mcfunction
/function stateful:test/phase1/bots
/function stateful:team/join_red
/function stateful:game/start
```

BOT準備完了の表示後に参加・開始する。試合中に `/kill @s` で自分の死亡からチケット-1、8秒待機、復活を確認できる。終了・再試合は `/function stateful:game/stop` → `/function stateful:game/reset` → `/function stateful:game/start`。

新規の別テストワールドでBOTや自動試験を利用する場合だけ、管理者が `/data modify storage stateful:lab allowed set value 1b` としてラボ許可を明示する。配布パックはこの許可を自動設定しない。Phase0のテスト、固定座標を使うPhase1ラボ、BOT・破壊的試験はこの印のあるワールドに限定する。`test_mode` / `normal_mode` の通常管理機能はこのラボ許可と別。

`test/phase1/bootstrap` は空のフラット検証場専用で、4地点を上書きしpeacefulへ変更する。制作中のマップでは実行せず、field/set_*を使う。`test/phase1/run_suite`、`six_bots`、`timing`、`private_guard`はテストデータ変更を含む試験用。普段の操作は上記botsとgameコマンドだけでよい。

## 最終試験結果

ローカル専用サーバーで44種類の自動チェックを実行し、各チェックの直近結果は全てPASS。人間6人のプレイ・クライアント描画試験をBOT6体で代替したという意味ではない。根拠は `STATEFUL_PHASE1_TEST_RESULTS.json` と `work/phase1/verified-server.log`。

確認済み:

- 初期30チケット、二重開始拒否、通常3vs3人数の検査、6BOTによる通常3vs3開始
- 実際の環境ダメージによる死亡→チケット29、死亡直後にBOTが切断しても処理
- 再接続で二重減少なし、復活期限維持、待機中spectator
- 8秒より前は復活しない、8秒経過後にadventure・チーム地点・HP20・鉄防具を復元
- 同tickの死亡カウンター差分と、6BOT環境での実際の両チーム同時死亡の双方で引き分け
- チケットの正の追加、負の追加、下限0への丸め、チケットによる勝利
- 短縮した制限時間で残存数の多い側が勝利、同点なら引き分け
- 二重終了拒否、カウントダウン中のstop、stopでは勝者なし、resetでIDLE
- 地点未設定・通常モードの人数不足では開始拒否、IDLE中の死亡カウンター増加でチケット処理なし
- 登録した試合エンティティと試合ドロップを除去し、無関係なエンティティ・私物ドロップを保持
- 古い試合の切断者が再接続した場合にactive/復活待機を解除
- 試合用属性だけ解除し、試験用の無関係な属性修正値は保持
- 私物がある参加を拒否して、その私物を保持
- RUNNING中の/reload後もbossbarを維持
- 発射者がオフラインでも、名簿UUIDとProjectileのOwner NBTを照合する回収経路を検証（同じバニラProjectile形式の矢で試験）

飛翔体回収の通常経路は`execute on origin`で発射者を確認し、解決できない場合だけ名簿のUUIDとOwnerを照合する。vanilla EntityReference.storeがUUIDUtil.CODECでOwnerを保存する点も26.2のクラスから確認した。試合用IDの飛翔体だけをこの自動判定へ渡す。

テスト中に見つけて修正した点:

1. CarpetのBOT生成は非同期。固定3秒後に開始すると片側が未参加になる場合があったため、必要BOT全員のログインを待つ方式へ変更。
2. 26.2の`scoreboard players add`は負数を受け付けない。チケットAPIは負数を一時スコアへsetし、operationで加算する方式へ変更。
3. 2BOT用の人数不足テストを6BOT参加後に再実行した際の前提不足を修正し、試験中だけ追加4BOTを退会させて正しく人数不足を再現。
4. /reloadでbossbarを常に隠す初版を修正し、試合状態に応じて維持。
5. カウンターを予約名`#RED/#BLUE`へ変更し、実ユーザー名RED/BLUEとの衝突を回避。表示名は色付きRED/BLUE。

最終状態はIDLE、各30・死亡1・復活8秒・時間1200秒・開始5秒・各3人。専用テストワールドだけtest_mode=1。データパック単体の初期値はtest_mode=0。一時サーバーを正常停止して保存後、検証済みワールドを通常インスタンスのテスト保存先へ反映し、同じ起動設定・バージョンでクライアントを再起動した。

元statefulは作業後にも全116ファイルのSHA256がバックアップ作成前と一致。WorldEdit・ブラシ・MOD構成は変更していない。

## 未検証のまま残す項目

- 人間クライアントでの復活は確認済み。正確な待機秒数・装備・title/subtitle・bossbar・Spell Engine HUDの重なりの個別確認
- 人間6人による同期・高負荷・通信切断・接続認証を含む運用試験
- 実時間で20分間通した負荷試験（勝敗の時間切れ試験は設定を短縮して実行）
- 実際のSpell Engine飛翔体の発射直後切断と、アンロード/再ロードを組み合わせた回収試験
- 召喚物・設置魔法の新ロードアウトへの組込み。今回は含めず、明示登録フックを用意した段階
- Phase0由来のスキル単位の被弾詠唱中断・全効果の個別FF等

起動時に「実験的な設定」の確認が出る場合は、対象がSTATEFUL_PHASE1_20261127であることを確認して続行する。バックアップは実施済み。この確認画面の存在を起動失敗やPhase1の合格として扱わず、ゲーム内のクライアント目視確認は別に記録する。

一時専用サーバーのpropertiesはローカルBOT試験専用。将来の公開サーバーにはそのまま転用せず、認証ありの正式な運用設定を別途作る。CarpetはBOT試験用で、試合コアそのものはCarpetコマンドを呼ばない。Carpetを除く本番パックを作る際は、Carpetコマンドを含むtest functionと対応する検証advancementを分離する。

## クライアント引き継ぎ

ユーザーが起動時の「実験的な内容」の確認画面を報告。続行して入る対象はSTATEFUL_PHASE1_20261127と案内済み。その後のログで同テストワールドの統合サーバー起動とPhase1 load、function読込エラーがないことを確認。本人による `/kill @s` からの復活の目視結果は返信待ちとして残す。配布ZIPと配置済みパックの150 functionを含む全ファイルは一致。最終確認時も元statefulの116ファイルは不変。

作業中に実際に容量不足が発生し、終了付近の空き容量は約80〜100MBだった。大きなワールド作業や追加バックアップ前には空きを確保する必要がある。今回、ユーザーの無関係なファイルの削除は行っていない。

## 人間クライアントの確認とサイドバー修正

ユーザーが実際に死亡後の復活を確認。一方、サイドバーにタイトルだけ出てチケット値がない不具合を報告した。原因は内部ホルダー名の先頭#がサイドバーで非表示扱いになること。自動サーバー試験はスコア値を検証したが、この描画問題は検出していなかった。

現行ホルダーを `stateful:RED` / `stateful:BLUE` へ変更。コロンは実ユーザー名に使用できず名前衝突を回避でき、#で始まらないためサイドバーへ表示できる。表示名は色付きRED/BLUE。`game/migrate_tickets`をloadから呼び、進行中の旧#RED/#BLUEの値を新ホルダーが未作成のときだけ引き継ぐ。試合の状態・時計・復活タイマーをリセットしない。現行版では上記旧ホルダー名の説明よりこの節が優先する。

配置・配布ZIPを更新済み。`/reload`で適用できる。修正後の目視結果は確認待ち。

## サイドバー修正の実機結果

ユーザーが `/reload` 後に「両チームの数値が表示された」と確認した。本人の死亡後の復活と、チケット2行の描画は人間クライアントでも確認済み。サーバー自動チェックの数値判定だけではサイドバー描画の問題を検出できなかった点を記録する。

CarpetのBOTは死亡すると接続を切る仕様がある。試合途中で同じBOTを戻すには `/player SF1_Blue spawn` または `/player SF1_Red spawn` を使用する。再接続後の待機・チーム復帰は試合コアが処理する。自動操作AIやBOTの自動再接続は今回のコアへ組み込まず、人間プレイヤーの復活とは区別する。BOTを新規参加者として追加する処理ではないため、試合中の再接続ではgame/resetやteam/join_*を実行しない。
