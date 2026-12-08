> 2026-12-01更新：現行ルールはA/Bの2拠点・100チケット・死亡−2。詳細は STATEFUL_TWO_POINTS.md。以下の過去検証記録は当時の条件。

# STATEFUL HUD

2026-11-30 / Minecraft Java26.2 / Fabric Loader0.19.3。

## 構成と責任範囲

`stateful_hud` は共通・サーバー・クライアントを1つの軽量jarに分けて実装。データパックは試合・チケット・拠点・職・復活の正本を引き続き管理する。HUD MODはそれらを読み取り、表示と通知だけを担当する。操作GUI、QWERキー、独自チャンピオン、ボス、勝敗ルールは追加しない。

両端にstateful-hud-0.1.0+26.2.jar、Fabric API、既存のSpell Engine1.10.9+26.2とstateful_basic_guard0.5.0以上が必要。専用サーバーも同じjarを使用する。clientエントリーポイントとclient mixinだけで描画クラスを読み込む。Neatは任意で、第三者jarは編集・削除しない。

## 実装した表示

- 両チームのチケット、試合時間、開始カウントダウン、拠点A/B/Cの所有・競合・進行度。
- 本人のチーム・職・現在HP/最大HP・黄色い追加HP。
- 味方の登録メンバー、生存/HP/最大HP、復活待機秒、OFFLINE。3vs3では本人を含む3人。
- チーム色のプレイヤー頭上バー。最大HPの違いと衝撃吸収に対応。
- 最大5件のキルフィード、チーム色、分かる場合のスキル名。
- 試合開始・終了、拠点取得/喪失、本人死亡、味方復活、チケット低下、全滅、DOUBLE/TRIPLE KILL、SHUT DOWN。
- 手動のローカルHUDプレビュー、TEAM WIPEの演出試験。

具体的な配置・テーマ比較・演出案は [STATEFUL_HUD_DESIGN.md](STATEFUL_HUD_DESIGN.md)。

## データ取得

|情報|正本|
|---|---|
|試合状態・世代・時間・勝者|sf1_rt の #state/#epoch/#remaining/#cd/#winner|
|チケット|sf1_tickets の stateful:RED / stateful:BLUE|
|正式ロスター|storage stateful:game roster|
|チーム・復活待機・期限|sf1_side / sf1_wait / sf1_due、#clock|
|チャンピオン|sf2_role|
|HP・最大HP・追加HP|サーバーのプレイヤー実値。本人はクライアントの同期値も使う|
|拠点|sf3_owner / sf3_state / sf3_pct の point.a/b/c、stateful:points の登録情報|
|死亡・致死ダメージ元|Fabric AFTER_DEATHのDamageSource。環境死に直近の攻撃者を代入しない|
|スキル|SpellImpactsの呼び出し中のスキル、native MELEEのactive skill。DoTはAttributedDots.resolveFatalで元スキルを取得|

サーバーから専用のversion1 payloadを送る。クライアントの受信能力がある場合だけ送信し、HUDなしのプレイヤーには従来表示を残す。敵のHP一覧や座標を専用パケットで送ることはしない。味方ロスターのHPだけを送信し、敵の頭上バーは既にクライアントが追跡している実体を遮蔽・透明化判定後に描く。

## TEAM WIPE

RUNNING中、現在の試合世代の正式ロスターを陣営ごとに評価する。人数が1人以上あり、全員が死亡または復活待機になった陣営について発火。切断しただけの生存者は死亡扱いにしない。未知のオフライン状態だけではラッチを解除せず、実際に誰かが生存して戻ったときに再び全滅可能にする。

全滅陣営ごとのラッチで、同じ全滅状態からの連続通知を防ぐ。相手にはTEAM WIPE、全滅した本人側にはTEAM WIPED、観戦者には陣営名を表示。終了通知の方が優先度が高く、チケット0による試合終了を全滅で上書きしない。

DOUBLE/TRIPLE KILLは同一使用者の10秒以内の2/3キル。死亡で連続記録を解除。SHUT DOWNはその試合で3キル以上連続していた相手を倒したとき。アシスト・ボス討伐・LAST STANDの判定は未実装。

## 通知と拡張API

`core` がデータ受信・イベント、`hud` が常時表示、`overhead` が頭上表示、`feed` がキルログ、`announce` が優先度と大型通知、`audio` がSE、`theme` が色と装飾、`debug` がローカルプレビューを担当する。

将来の中立目標はサーバー側で以下を呼ぶ形に拡張できる。

```java
HudServer.announce(server, "boss_slain", 85, winningSide, "", "討伐したボス名");
HudServer.announce(server, "objective_secured", 70, winningSide, "", "目標名");
```

これは表示APIであり、討伐者判定や報酬をHUDが決めるものではない。

## 既存表示との共存

HUDが有効な間だけ、従来のチケットsidebar、試合title/actionbarをクライアント側で置換する。STATEFULの時計・拠点bossbarはサーバーから伝えるUUIDで限定して描画を省き、別のボスバーは残す。HUDを無効にすると既存表示に戻る。サーバーのscoreboard/bossbar/titleを削除しない。

頭上表示の置換はSTATEFULのRED/BLUEプレイヤーだけ。無関係なMob・Neatの既存設定は維持。通常攻撃・ホットバー・Spell EngineのスキルHUD・CD表示はそのまま。

## コマンド

- `/statefulhud preview`：クライアントだけのダミー表示（offまで維持）。サーバーのチケットやHPを変えない。
- `/statefulhud wipe`：TEAM WIPEのローカル見た目試験。
- `/statefulhud off`：プレビューを終了。実試合の通常同期は次のパケットで復帰する。
- `/stateful_hud status`：管理者用のサーバー診断。
- `/stateful_hud demo`：許可された検証ワールド・非試合中のみ、本人へ全滅演出を送信。

プレビューは「HUD PREVIEW」と明記する。ダミー値による見た目確認と本物の試合試験を混同しない。

## 設定

`config/stateful_hud.json`：enabled、overhead、sound、replaceLegacy、scale、overheadRange。scaleは0.65〜1.4、距離8〜48、標準32。変更は再起動後に適用。

## 負荷・安全性

- サーバーの取得と同期は4tickごと（最大5Hz）。全滅は通常最大0.2秒程度遅れて表示される。
- 通常の描画に表示エンティティを生成しない。専用パケットは24,000文字で上限を設ける。
- ロスター10人、画面上のロスター5人、近傍の頭上バー12人、キルフィード5件、通知待機8件、サーバーイベント履歴64件で制限。
- 頭上バーは距離・透明・生存・画角を先に除外し、表示候補だけブロックraycastを行う。
- ワールド未参加/未開始/同期停止ではHUDを停止。切断時に受信データと通知を破棄。
- クライアント→サーバーの試合操作パケットは追加しない。HUDから試合状態・ダメージを操作できない。

## 検証結果・制約

起動・画面・イベントの確定結果を追記する。壁・透明化・実プレイヤー6人での負荷と音量は手動試験が必要。未実行の試験は成功扱いしない。


## 今回の確定した試験結果

別のローカルFabric専用サーバーで、6体のCarpetプレイヤーBOTを正式なPhase3ロスターに登録し、既存のgame/startで3vs3を開始した。

確認済み：

- MC26.2/Fabric0.19.3で共通・サーバー部分が起動。既存のConquest開始・チケット処理・職支給を維持。
- 開始、拠点Aの中立→RED、REDのチケット30→8に対応するイベント。
- 実際の3連続の致死ダメージから、3キル＋死亡＋DOUBLE KILL＋TRIPLE KILL＋BLUEのTEAM WIPE。
- 全滅のまま20tick進めてもイベント数が増えず、重複発火しない。
- オフラインの待機フラグを一時的に変えても、生存が確認できないだけではラッチを再装填しない。
- 同じプレイヤーを再接続・生存へ戻すと味方復活イベント。
- 3キルを持つ使用者を倒すとSHUT DOWN。
- native Spell Engineの双刃斬で実際に倒し、キルイベントにstateful:assassin/basic_attackを取得。
- 勝利条件によるRED勝利と管理停止の終了通知。試合リセットも既存functionで実行。

試験途中の最初の開始は、以前の検証用sf2_testタグが残っていて既存の開始バリデーションに拒否された。テストBOTの試験モードを終了してやり直した。復活後の2度目の全滅試験はCarpetの再接続直後の無敵時間でダメージが拒否されたため、そのケースは成功扱いしない。

クライアントは、専用のwork/hud/clientへ作ったコピーとローカル検証用名HudQAで起動した。ユーザーの認証情報は読み取っていない。そのためオンラインのユーザー属性/Realmsへの401は想定内で、マルチ接続の確認ではない。初回にTTFのファイル名が大文字を含んでロード拒否されたが、小文字の正しいResourceLocationへ直してリソース読み込みエラーを解消した。

**実画面確認は未完了。** ゲーム画面を操作ツールが認識できず、クライアントはワールド入場前で停止している。実験的設定等の画面内容はユーザーへ確認を依頼中。画面の見栄え、頭上表示の遮蔽/透明化、SE音量、6クライアントでの描画負荷、実クライアントでのパケット表示を確認済みとは扱わない。

実装コード上は、F1非表示、復活待機中の本人HPを0として扱う表示、無関係なtitle/actionbar/sidebarを残す限定置換、透明な衝突ブロック越しも抑える保守的な遮蔽処理を含む。激しい視点揺れでの投影位置や狭い画面のレイアウトも手動確認が必要。

証跡：work/hud/evidence/backend-tests.log、backend-advanced.log、backend-events.json、advanced-events.json、checks.json。HUD PREVIEWはダミーデータのデザイン試験であり、試合ロジックの実証ではない。

## 手動チェックリスト

- [ ] テストワールドで /statefulhud preview → 文字・金属枠・上下左右の重なりを確認。
- [ ] /statefulhud wipe → 添付案に沿った紫のバナー・紋章・SE・フェードを確認。
- [ ] プレビュー終了後、実試合でチケット・時間・拠点値が既存statusと一致する。
- [ ] HPが異なる赤/青の2人でHP減少・黄色い追加HP・死亡・復活を確認。
- [ ] 壁を挟む/透明化する/距離外へ出ると頭上バーと置換名札が見えない。
- [ ] HUD表示中にNeatのプレイヤーバーが重複せず、MobのNeatは維持される。
- [ ] Spell Engineのホットバー・詠唱・CDと重ならない。
- [ ] 3人全滅時のTEAM WIPE/TEAM WIPEDが陣営ごとに正しく、一度だけ出る。
- [ ] 復活後の再全滅、同時全滅、実プレイヤー切断/再接続、終了優先表示。
- [ ] 6クライアントでの負荷・解像度・GUI倍率・音量を調整。


配置済みjar：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/mods/stateful-hud-0.1.0+26.2.jar`

バックアップ：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/hud-20261130-165908`

ソース：`stateful_hud_source.zip`。既存のMOD jar・原本statefulのハッシュ不変を確認済み。実画面の確認は未完了。

頭上バーは照準中の相手・近い相手を先に処理し、重なる遠方のバーは抑制する。従来表示の置換もSTATEFULの既知のtitle/RESPAWN actionbar/チケットsidebarに限定し、他MODの通知は残す。連続キル履歴はメモリ内のため、試合中のサーバー再起動ではリセットされる。


## 画面確認の続報

2026-11-30、ユーザーがテストコピーの確認を進めて入場。ネイティブの保存画像で上部チケット・拠点・味方一覧・キルフィード・本人HPが描画されることを確認した（HUD PREVIEWのダミーデータ）。最初の全滅演出は地形読み込み画面の間に消えていたため、自動再生をscreen==nullになるまで待つよう修正。プレビューの自動終了も除去し、/statefulhud offまで維持する。これらの修正は再起動後に反映される。全滅バナー自体の表示時間は3.6秒を維持し、/statefulhud wipeで再試行可能。


## TEAM WIPEの可読性調整

2026-11-30、ユーザーの指摘を受けて、英字を太字化・白に近い薄紫へ変更し、暗い8方向の縁取りを追加。画面幅に収まる範囲で少し大きくし、日本語の説明も白＋影へ変更。帯の背景は濃くして明るい空や地形に対するコントラストを上げた。コンパイル・jar配置は確認済み。変更後の実画面は未確認で、Minecraft再起動後に/statefulhud wipeで確認する。

## 2026-12-01: Skill cooldown cards
Four permanent cards above the hotbar show slots 2-5, Japanese names, READY or remaining seconds, and recovery progress. Ultimate READY is gold. Below 10 seconds the timer uses tenths; otherwise whole seconds, rounded up. Missing registry entries show --.
Reads SpellCaster.Player.getCooldownManager().getCooldownDuration/getCooldownProgress using actual SpellRegistry holders. No separate timer or server cooldown changes. READY means cooldown complete, not that all targeting or life-state conditions are met.
Sources: work/hud/src/net/stateful/hud/hud/SkillCooldownHud.java and MatchHud.java. Compiled successfully against installed jars with Java25; installed HUD rebuilt. In-game layout, GUI scaling and overlap with Spell Engine remain unverified. Restart Minecraft to load. Backup: work/hud/backup-cooldowns. Original stateful and datapacks unchanged.

## 2026-12-01: Hotbar cooldown replacement
Replaces separate cooldown cards with overlays directly on vanilla hotbar slots 2-5. Native GUI coordinates are used independently of STATEFUL HUD scale. Draws existing 16x16 champion spell textures, dark cooldown mask, remaining seconds, ready underline, and gold ultimate-ready border. Textures are bundled in the HUD jar as well as the existing resource pack. Only STATEFUL champion-tagged items are overlaid; empty/unrelated slots and spectator hotbars remain untouched. Actual item components, combat behavior and inventory contents are unchanged. Inventory-screen item icons remain original; this change targets the bottom hotbar during play.
Built against installed Minecraft/Spell Engine APIs successfully. In-game visual alignment and readability remain unverified; restart Minecraft and enter the champion test with actual loadout items to check. Preview without champion items intentionally does not paint skill icons over unrelated inventory. Prior card source and jar are retained in work/hud/backup-cooldowns.

## 2026-12-01: Compact overhead health
Moved nearby-player HP numbers inside the overhead health bar, centered at 0.7 font scale with shadow. Bar height 4 -> 8 GUI pixels, label below removed, background made translucent. Name remains above. Applies equally to team-colored enemy and ally bars, preserves range/occlusion/stealth checks. Source Overhead.java, prior copy work/hud/backup-subtle/Overhead.java. Compiled against installed APIs; in-game visual verification pending. Restart Minecraft. Original world unchanged.
