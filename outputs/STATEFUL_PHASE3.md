# STATEFUL Phase 3：拠点占領・領土争奪システム

2026-11-27。Phase 1の試合状態・チケット・死亡/復活、Phase 2の4職16スキルを維持し、データパックにConquestを追加した。独自Fabric MOD、地形変更、新チャンピオン、拠点リスポーンは追加していない。

## 1. 環境・配置・保護

Minecraft Java 26.2 / Fabric Loader 0.19.3 / Java 25 / 起動設定「stateful - WorldEdit」。Spell Engine 1.10.9+26.2、Wizards・Rogues & Warriors・Paladins & Priests 3.1.3.003+26.2と既存依存MODをそのまま使用。既存WorldEdit、ブラシ、Neatと目盛り表示を保持。今回MODのダウンロードやjar変更は行っていない。

- 実装元：この資料と同じフォルダの `stateful_phase3/`。
- 配布用：`stateful_phase3.zip`。Phase 0〜2を含む統合版なので、旧パックと同時に有効化しない。
- インストール先：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/saves/STATEFUL_PHASE3_20261127/datapacks/stateful_phase3`。
- アイコン・日本語：同テストワールドの `resourcepacks/resources.zip`（Phase 2の既存パックを継承）。
- 原本：`/Users/motok/Library/Application Support/minecraft/saves/stateful`。今回ここにデータパックを導入していない。インスタンスのsaves/statefulはこの原本へのリンク。
- バックアップ：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/phase3-20261127-145624`。原本116ファイルのSHA-256記録と原本コピー、終了・保存後のPhase 2テストワールドを保持。
- テスト結果：`STATEFUL_PHASE3_TEST_RESULTS.json`。ローカル専用サーバーの証拠ログは `work/phase3/evidence/server.log`。

新しいPhase 3は閉じたテスト用ベースラインから作成した。現在操作中のワールドを稼働中にコピーせず、Phase 2クライアントは正常終了後にバックアップした。新テストワールドに限り、コピー元の人間プレイヤー記録を退避して新規開始にした。元のPhase 2と原本のプレイヤーデータは保持している。

## 2. まず1人で試す

`STATEFUL_PHASE3_20261127` に入る。実験的内容の確認は、このテストワールドであることを確認して続行する。私物は持ち込まない。

```mcfunction
/function stateful:test/phase3/solo
```

`[SF3_READY] six champions and ABC registered` を待つ。初回はCarpet BOTのプロフィール取得で待つ場合がある。準備中にstartしない。

```mcfunction
/function stateful:test/phase3/play
/function stateful:game/start
/function stateful:test/phase3/red_push
```

playはREDのSupport BOTを参加解除して退場させ、空いた枠へ本人をRED Supportとして登録する。これで人間1+BOT5の3vs3になる。REDの残りはAssassin/Mage、BLUEはAssassin/Mage/Tank。本人は `/trigger sf2_pick set 3` でTankへ変更できるが、味方BOTと同職の1・2は既定の重複禁止で拒否される。開始後の通常職変更は不可。

red_pushはRED BOTをA・B、BLUE BOT1体をCへ配置する。人間も拠点へ入り、人数による速度変化を試せる。`/function stateful:test/phase3/contest` でBへ赤青BOTを配置し、競合を作る。BOTは静止した試験役であり、自動で索敵・巡回して戦うAIではない。攻撃・回復・復活の手動テストは従来どおり可能。

```mcfunction
/function stateful:point/status
/function stateful:game/stop
/function stateful:game/reset
```

再試合は私物なしでgame/start。game/resetは拠点座標と職の選択を残す。テストを最初から準備し直す場合、試合をresetしてからsoloを使う。退場したBOTだけを再準備し、既存BOTの「既に参加中」という表示は異常ではない。

このsolo/ready/play/red_push/contestは **平坦なPhase 3テストワールド専用**。A=(0,-60,0)、B=(24,-60,0)、C=(48,-60,0)、RED=(-16,-60,0)、BLUE=(64,-60,0)、待機=(0,-60,24)。地形は置換しないが、これらの固定試験座標を原本の制作マップで使ってはいけない。本番の拠点座標は次の管理コマンドで登録する。

## 3. 制作マップでの登録・開始

試合状態がIDLEのとき、中心にしたい場所へ立って実行する。自動で自分のディメンションと足元座標を保存する。

```mcfunction
/function stateful:field/point/a/set
/function stateful:field/point/b/set
/function stateful:field/point/c/set
/function stateful:point/debug
```

debugは30秒間、名前付きの柱と円周を表示。ブロックは置かない。中心は小数座標をそのまま使用し、整数の中心も0.5ブロックずれないよう相対座標でコマンドを実行する。Y範囲は中心上下3。円周パーティクルは足元の水平境界を示し、上下の境界線は描かないためstatusのheight値も確認する。

Phase 1のRED/BLUEスポーン、待機・観戦地点も別途登録する。

```mcfunction
/function stateful:field/set_red_spawn
/function stateful:field/set_blue_spawn
/function stateful:field/set_lobby
/function stateful:field/set_spectator
/function stateful:point/mode_conquest
/function stateful:game/start
```

参加者はteam/join_red・join_blue、triggerで職選択を済ませる。通常は各3人、私物・防具・オフハンド空欄が必要。少人数確認はPhase 1のtest_modeを使用できるが、生存・正式参加・チーム・現在試合のepochという占領資格は緩めない。有効拠点が0、未登録の有効拠点、範囲/時間設定不正があるとConquest開始を拒否する。

TDMはIDLE中に `/function stateful:point/mode_tdm`。拠点未登録でも従来の対戦ができる。既存Phase 1のTDM試験用functionはTDMを明示的に選択するため、Conquestへ戻す際はmode_conquestを実行する。

## 4. 占領の状態とルール

中央storageは `stateful:points`。`ids` は処理順のID一覧、`points.<id>` はID、表示名、enabled、registered、x/y/z、dim、radius、height、owner、state、progress、capturing、red_count、blue_count。`dimensions` は表示後始末用の登録済みディメンション一覧。座標はエンティティの読み込み状態に依存せずstorageへ保存する。

実行時の正はscoreboardの `point.<id>`：`sf3_owner`（0中立/1RED/2BLUE）、`sf3_prog`（符号付き進行）、`sf3_state`（0NEUTRAL/1RED/2BLUE/3CAPTURING/4CONTESTED）、`sf3_red`、`sf3_blue`、`sf3_pct`。通常はstorageを直接編集せず管理functionを使う。scoreboardの更新後にstorageへ同期する。

- 水平距離は円、Y差は絶対値で別判定する円柱。初期半径6、上下3。足元位置で判定し、境界は含む。
- 対象はオンラインの正式参加者（sf1_enrolled）かつ現在試合の生存者（sf1_active、epoch一致、sf1_wait=0）、実チームとsf1_side一致、冒険モード、Healthが0でないプレイヤー。
- 観戦・復活待機・未参加・未所属・旧試合・別ディメンションを除外。召喚物、一般NPC、ペットはプレイヤーセレクタの対象外。Carpet BOTは明示的に正式参加登録した場合にだけプレイヤーとして数える。透明化は除外条件にしない。
- REDだけなら正方向、BLUEだけなら負方向へ進行。両方いるとCONTESTEDで停止。誰もいなければ進行も所有権も維持する。
- 中立で敵だけに交代すると、蓄積分を0まで巻き戻し、その先で逆方向の占領を進める。例：RED25%からBLUE1人だけなら、2.5秒で0、その後10秒でBLUE占領。進行分を即座に敵へ譲渡する仕様ではない。
- 敵所有でも満了まで以前の所有権が残り、満了時に一度で変更する。中立化の別工程はない。
- 自陣所有は再占領不要。敵の途中進行が残っていれば、自陣の生存者だけで0へ戻せる。
- 満了は±14000。占領時は所有者を変更し進行0へ戻す。不正な負の百分率や100%超の表示を作らない。
- 人数1/2/3以上で10/7/5秒。途中の人数変化は速度だけを変え、蓄積を残す。4人以上も3人速度が上限。

所有権とstateは別のため、「BLUE所有・REDが占領中」「RED所有・競合中」も表現できる。所有権が変わると正式参加者へ通知する。

## 5. チケット減少と勝敗

敵の所有が0〜1ならなし、2なら30秒に1、3以上なら15秒に1。判定は拠点の所有権を使い、途中の占領や競合で所有権が残る間は圧力も残る。

各チーム別の `#red_debt` / `#blue_debt`（sf3_rt）に、不利な状態で経過した時間を重み付きで蓄積する。2拠点なら1倍、3以上なら2倍。初期設定では30秒相当の蓄積で1減少し、その分だけ差し引く。0〜1へ戻ると加算を停止するが蓄積は消さない。2→1→2の反復で減少を回避できない。2で15秒蓄積後に3へ変われば、さらに7.5秒で減少する。試合開始/resetだけで蓄積を0へ戻す。

一般設定では上限=interval2×interval3、2拠点の5tick加算=interval3×5、3以上=interval2×5なので、異なる間隔へ変更しても進捗割合を維持する。試合中の設定変更は禁止する。

game/runningは死亡を全員分収集→拠点更新と圧力減少を同じdeltaへ追加→Phase 1のtickets/applyで両チームをまとめて反映→既存check_end。負値は0へ丸める。同一tickで両方0なら引き分け。拠点処理から先に片側だけの勝利を確定しない。

占領/圧力のサンプリングは5tick（0.25ゲーム秒）単位。自動奪取・境界侵入と同じサンプルの圧力は最大0.25秒の量子化がある。20TPS基準のゲームtickで統一し、サーバーが遅い場合の壁時計秒数は長くなる。

## 6. 表示

- 既存sidebar：RED/BLUEチケットを維持。
- 既存時計bossbar：残り秒数に `A:RED B:NEUTRAL C:BLUE` のような全体状況を追加。色はRED赤、BLUE青、中立白、競合黄。
- 拠点内bossbar：名前、所有、state、進行側、百分率。正式な生存者だけへ配信。競合ならCONTESTED、確定済みならRED/BLUEを表示。占領満了の進行は0へ戻るため、完了は所有状態と通知で確認する。
- 中心：Text Displayと細い色付きBlock Displayの柱。ブロックを設置せず建築物を変更しない。占領中の色は所有権、競合中は黄色。
- 円周：近くにプレイヤーがいる拠点で最大16粒/秒。既定3拠点で最大48粒/秒。表示更新は1秒ごと、進行バーは0.25秒ごと。

actionbarは追加しないので、復活カウントとSpell Engineの表示を上書きしない。複数拠点の範囲が重なる場合、複数の拠点バーが出るため、登録位置は管理者が分離する。既存HP表示を変更していない。

## 7. 管理コマンド

|function|用途・制約|
|---|---|
|`field/point/a/set`、b、c|現在位置登録/再登録、IDLEのみ|
|`field/point/a/remove`、b、c|無効化・未登録化、IDLEのみ。再setで有効化|
|`point/register {id:"d"}`|既存の独自IDを現在位置へ登録|
|`point/add {id:"d",name:"D"}`|独自拠点追加して現在位置へ登録。合計8IDまで|
|`point/remove {id:"d"}`|独自拠点無効化。IDと設定は保存|
|`point/rename {id:"a",name:"北門"}`|表示名変更、IDLEのみ|
|`point/options {id:"a",radius100:600,height100:300}`|半径とY半幅を100倍整数で指定|
|`point/config/set {key:"bleed_amount",value:1}`|共通設定変更。不正なら元値へ戻す。IDLEのみ|
|`point/status`|登録情報と設定、圧力蓄積を表示|
|`point/reset`|中立・進行・蓄積・表示の初期化。IDLE/FINISHED/RESETTINGのみ|
|`point/debug`|IDLEで30秒プレビュー|
|`point/mode_conquest` / `point/mode_tdm`|次の試合モード、IDLEのみ|
|`point/force/a/red` / blue / neutral|開発用の所有強制変更。b・cも同様|
|`point/force {id:"d",owner:1}`|任意IDへ0中立/1赤/2青を強制|
|`point/help`|操作案内|

実際は先頭に `/function stateful:` を付ける。追加IDは英小文字・数字・アンダースコアのみの短い識別子を使い、既存IDを再利用しない。表示名に引用符・バックスラッシュを入れる場合はJSON/SNBTとマクロ展開のエスケープが必要なので、通常の短い名前を推奨。

forceとtest/phase3以下は `stateful:lab {allowed:1b}` のある試験環境に限る。原本や本番へ検証機能を不用意に有効化しない。forceは蓄積タイマーをリセットしない。

無効化されたIDは一覧に残り8IDの枠を使う。恒久的に拠点構成を作り直す開発者は、バックアップしてIDLEでidsと対応points項目・bossbarを一緒に管理する。通常の増減はremoveと再registerで行う。

## 8. パラメータ

共通はstorage `stateful:points config`、初期定義は `data/stateful/function/point/defaults.mcfunction`。defaultsを直接実行すると登録全体も初期化するため、調整目的では実行せずsetterを使う。

|キー|初期値|単位・範囲|
|---|---:|---|
|enabled|1|0=TDM、1=Conquest|
|capture_one_ticks|200|1人占領時間、5〜12000tick|
|capture_two_ticks|140|2人、同上|
|capture_three_ticks|100|3人以上、同上|
|number_bonus|1|0で全人数を1人速度へ統一|
|bleed_two_threshold|2|通常圧力の敵拠点数、1〜8|
|bleed_three_threshold|3|強圧力の敵拠点数、1〜8、通常以上|
|bleed_two_ticks|600|通常減少間隔、5〜12000tick|
|bleed_three_ticks|300|強減少間隔、5〜12000tick|
|bleed_amount|1|1回の減少、1〜100|

占領速度は5tickごとに `floor(70000 / capture_*_ticks)` 単位を加算し、14000で満了。初期値は正確に10/7/5秒。任意の数値は整数化により遅めの近似になるため、実効時間は `ceil(14000 / floor(70000/T)) ×5tick` で確認する。非常に長い設定では誤差が増える。変更後は次試合開始時に値を固定する。

拠点ごとの半径は0.5〜32、Y半幅は0.25〜16。人数候補の検索範囲40はこの最大円柱を包含する。登録情報の範囲検証は開始時にも行う。設定値は本格バランスの最終値ではない。

## 9. 状態遷移・既存実装との連携

1. IDLEで設定・登録・参加・職選択。
2. start/validateがPhase 1・2条件と拠点条件を確認。PREPARATION/COUNTDOWNは占領しない。
3. RUNNINGへのbeginで全拠点中立、進行と蓄積0、表示を準備。
4. RUNNINGのみ5tickごとの人数・占領・圧力処理。死亡でsf1_waitへ移った人を同サンプルから除外。
5. Phase 1のfinishが占領/減少を停止し、最終拠点状況を通知。拠点バー・表示を撤去。
6. resetは拠点座標・名前・半径・有効設定を維持して所有/進行/蓄積を初期化。次試合でも再登録不要。

復活は既存の本拠地のみ。占領情報をspawn保存先へ書き込まない。チャンピオン属性・装備・同職復活・CD管理もPhase 2を呼ぶ。

後始末は独自 `sf3_display` タグ付き表示だけを対象とする。周辺の全エンティティや無関係なアイテムを削除しない。未読み込みチャンクの表示は検索できないため、IDLE/FINISHEDでは1秒ごとに登録済みディメンション内の読み込まれた該当表示を回収する。常時チャンク読み込みを追加していない。リセットと同時に未読み込み表示が物理削除されたことまでは保証しない。

## 10. ファイル構成

```text
stateful_phase3/
  pack.mcmeta
  data/minecraft/tags/function/{load,tick}.json
  data/stateful/function/
    game/               # validate/begin/running/finish/resetから拠点へ接続
    team/ session/      # 既存チーム・死亡・復活
    champion/ combat/   # 既存4職・戦闘
    field/point/a|b|c/  # 現在位置登録・無効化
    point/
      load defaults apply_config validate* config/set
      register add remove options rename remember_dimension
      tick sample* scan advance capture sync bleed*
      bar hud_append render ring particle preview*
      reset* hide* cleanup* finish force* status debug help mode_*
    ui/running          # 既存時計へ全拠点状況追加
    test/phase3/        # SOLO fixtureと検証function
  data/stateful/spell/champion/  # Phase 2の16JSONを変更せず継承
```

データパックは統合版1個として配布する。旧Phase 0〜2パックを同じワールドで重複ロードしない。既存検証機能の実装は残っているが、新規ワールドで試験用lab許可がなければ開発fixtureは実行できない。

## 11. 実行済みテスト

同じMinecraft/Fabric/共通戦闘MODを使った、localhost限定Fabric専用サーバーで **93種類の検証を実行し、最終結果は全てPASS**。6体の正式参加Carpet BOTに4職を割り当てた。単なるJSON構文チェックだけではない。

- 1人39サンプルで未完、40で完了、2人27で未完28で完了、3人19で未完20で完了。
- 人数変化で進行維持、無人維持、競合停止と人数、逆方向への巻き戻し、敵拠点奪取、自陣再占領不要、人数補正無効化。
- 円周ちょうど、円外、Y外、四角形と円の違い、球と円柱の違い。観戦/待機/未参加/未所属/旧epoch/別次元を除外、透明化をカウント、ペット・召喚相当の非プレイヤーを除外。
- 2/3拠点の圧力、0〜1で蓄積保持、圧力切り替え、死亡deltaとの合算、負値防止。
- 通常のgame/tickを実際に195tick+5tick進め、1人占領200tickを確認。表示2種類の生成、範囲内1人だけの拠点バー、6人への全体バーをサーバー側で確認。
- 占領途中の実ダメージ死亡、チケット1減、死亡者除外と途中進行保持、8秒後の復活・職維持・二重減算なし。
- BOTの通常切断・再接続、途中進行と職保持、切断で減算なし、再接続後のカウント再開。
- 通常tickで2拠点595tick時未減少、600で減少。3拠点300tickで減少。
- 同一tickの実死亡2名と拠点減少を合算し、両チーム0・引き分け・終了を確認。
- 終了後100tickの圧力停止、表示回収、中立リセット・座標保持。未登録拒否、TDMは未登録不要、不正設定復元、個別範囲、追加D拠点・無効化。
- 2試合目の開始・中立/蓄積初期化、拠点減少だけによるBLUE勝利、再リセット。管理者stop後の圧力停止。

初期試験ではマクロ行の記法、整数座標の0.5補正、試験一括実行のコマンド予算、BOT再接続完了前の早すぎる確認で失敗があった。修正/待機して再試験し、最終結果へ最新の判定を採用している。失敗も生ログに残す。特にCarpetの `/kill BOT` は退場となりdeathCountが増えない経路があるため、死亡検証は `/damage BOT 1000 minecraft:out_of_world` を使い、接続直後の無敵時間が終わってから行った。

静的解析ではPhase 2の16スキルJSONをそのまま継承したことと、拠点処理が既存ticket deltaへ合流することを確認。Phase 0/1/2の過去の全試験を今回すべて再実行した、という意味ではない。

## 12. 未検証・手動チェック

サーバーが正しい表示エンティティ/バー配信を作ることは確認したが、クライアントでの読みやすさ・遮蔽・パーティクル見え方はユーザー確認待ち。既存Phase 2のアイコン・日本語表示確認を新規拠点表示の確認と混同しない。

|目的|人数|手順|期待結果・合格条件|
|---|---|---|---|
|1人占領の実画面|人間1+BOT|solo→play→start、Aへ入る。statusと時計を見る|約10ゲーム秒、名前・白→赤・通知・進行バーを確認|
|人数補正|人間1+BOT|red_push後にAの味方BOTへ合流/離脱|進行を残して2人速度へ変化。3人はBOTを追加配置|
|競合|人間1+BOT|contest、Bへ行く|黄色/CONTESTED、敵が出るまで進行不変|
|回復・戦闘・占領|人間1+BOT|拠点内で攻撃・Support回復、敵を倒す|味方FF規則維持、死亡者が占領から外れる。スキル毎の詳細FFはPhase 2未検証を継続|
|実人間の切断/復活|人間2以上|占領途中・復活待機中に接続し直す|同職・チーム復帰、チケット二重減算なし、待機中は占領不可|
|6人同時戦闘|人間6|4職を組み合わせて3vs3、複数拠点で魔法/近接を同時実行|継続的遅延・クラッシュ・カウント漏れなし。MSPT/TPSを測定|
|20分連続試合|人間またはBOT|通常設定で時間切れまで試合、resetし再試合|タイムアウト勝敗、時計/チケット/拠点/装備が整合|
|ディメンションと再読込|人間1以上|別次元拠点登録、遠方へ移動、終了/reset後に戻る|他次元から占領不可、余分な表示が読み込み後に回収される|
|表示・透明化|人間2以上|透明化・遮蔽物・異なるHPの職で確認|拠点占領資格は維持。Neat表示の公平性は別途判断|

BOT6体でのコマンド/状態検証は、人間6クライアントのネットワーク負荷や、6人同時の全スキル連打の性能保証ではない。今回のtick/queryは停止/待機中サンプルなので戦闘性能の測定値として採用しない。

Phase 2からの既知の制約（スキル単位の被弾中断、同tickの装備受け渡し/複製に対する厳密な防止、召喚/CLOUD系の味方判定、Neatと透明化/壁越し視認）を今回解決済みにしていない。新規Conquestはこれらを変更しない。

## 13. 次Phaseへの引き継ぎ

拠点の地形制作に合わせて、半径・Y・重なり・遮蔽物・高低差を実測する。試合進行・死亡/復活・同職再支給・拠点チケット減少はサーバー側でつながったので、次は人間を含む対戦で表示・負荷・戦略性を検証する。

中立ボス、経済、拠点固有効果、占領地リスポーン、独自HUD、地形破壊/復元、新規職、本格バランスは未実装。原本statefulへの反映は、制作マップの登録座標と試験結果を確認して別途行う。
