# STATEFUL Phase 2：チャンピオンシステム

2026-11-27。Minecraft 26.2 / Fabric Loader 0.19.3 / 起動設定「stateful - WorldEdit」。既存MODのjar、WorldEdit、ブラシ設定、原本statefulは変更していない。

## 実装と配置

4職（アサシン・メイジ・タンク・サポート）、各4スキル、専用装備・属性、選択・重複制限・復活時再支給を既存Phase 1に統合した。Phase 0の手動検証functionも保持。チケット・拠点・チャンピオン間の固定相性倍率は追加していない。

- 配布元：この資料と同じoutputs内の `stateful_phase2/`、`stateful_phase2.zip`。
- 稼働テストワールド：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/saves/STATEFUL_PHASE2_20261127`。
- 原本：`/Users/motok/Library/Application Support/minecraft/saves/stateful`。インスタンスのsaves/statefulはここへのシンボリックリンク。原本にはPhase 2を配置していない。
- 保持バックアップ：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/phase2-20261127-135339`。原本・設定・MODなどに加えPhase 2試験開始用ベースラインを保持。
- 詳細な職・16スキル・数式・属性・調整箇所：`STATEFUL_CHAMPIONS.md`。

パック内は `data/stateful/function/champion/` を中心に、選択・共通支給・職別属性・管理者操作・試験を分離。`game/`、`team/`、`session/`、`field/`、`ui/` はPhase 1の責務を維持。独自スキルは `data/stateful/spell/champion/<職>/<スキル>.json`。本実装のパッシブは空の拡張用処理とし、今回は追加していない。

## 操作手順

テストワールドで私物を保管し、インベントリ・防具・オフハンドを空にして状態効果を解除してから実行する。

```mcfunction
/function stateful:champion/test/enter
/trigger sf2_pick set 1
/function stateful:champion/test/targets
```

番号は1アサシン、2メイジ、3タンク、4サポート。試験モードでは番号を変えて自由に再支給できる。ホットバー1は左クリック通常攻撃、2〜5は右クリックの専用スキル。詠唱ありは長押しする。6〜9とオフハンドは空欄を維持する。スキル名・説明はアイテムと標準Spell Engine HUDで確認できる。

赤BOT `S2_Ally` が味方、青BOT `S2_Enemy` が敵。BOTは最大HP40、死亡後は再度targetsで準備。回復前はtargets_hurt、数値確認はinspect。近接では射程内へ接近する。

```mcfunction
/function stateful:champion/test/targets_hurt
/function stateful:champion/test/inspect
/function stateful:champion/test/stats
/function stateful:champion/test/resupply
/function stateful:champion/test/heal
/function stateful:champion/test/cooldown
/function stateful:champion/status
/function stateful:champion/test/targets_remove
/function stateful:champion/test/exit
```

resupplyは装備のみを再支給し、回復・CDリセットは行わない。healとcooldownは明示的な試験操作。試験モード退出時に元の属性・モード・チームを戻す。実戦開始前に必ず退出する。

通常の試合ではPhase 1の地点登録・参加を行い、IDLE中に各プレイヤーがtriggerで職を選択してからgame/start。選択がない参加者、禁止された重複、試験モード参加者がいると開始を拒否する。既存の `/function stateful:test/phase1/bots` でもBOTに職を設定するが、準備完了を待ち、人間も自身の職を選ぶ。REDのTankやBLUEのMageと同じ職を選ぶと既定では拒否される。

## 管理・設定

|操作|function / 設定|
|---|---|
|直接選択|`stateful:champion/select/assassin`、`mage`、`tank`、`support`|
|選択解除・予約解除|`stateful:champion/reset`|
|選択確認|`stateful:champion/status`|
|管理者による強制変更|対象として `stateful:champion/admin/force/<職>` を実行|
|同チーム重複を許可|`/function stateful:config/set {key:"allow_duplicates",value:1}`|
|同チーム重複を禁止（既定）|上記valueを0|

通常変更はIDLEのみ。開始時に選択をロックし、試合中の通常変更を拒否する。管理者強制変更は開発用で重複制約を迂回し、装備・属性・HPを再設定するがCDは消さない。対戦中の利用は管理者が判断する。

切断者も同チームの職予約を保持する。team/leaveまたはchampion/resetで解除する。チーム変更時は旧選択を解除、同じチームへの再参加は保持する。試合リセット時は装備・適用属性を解除するが、次試合のための職選択は保持する。

## 属性と復活

15種類の元のbase値をプレイヤーID別storageへ保存し、職変更時は一度復元してから新しい値を適用する。取得可能な属性NBTでは正確なbaseを保存、コマンド取得では小数6桁の代替経路を持つ。武器・防具の標準attribute_modifiersを空にし、二重加算を避ける。

Phase 1の復活経路から独立したloadoutを呼び、同職の装備・属性を復元する。HP・効果・CDの初期化は既存の復活処理で行う。通常の装備補修ではCDを消さない。実測属性は `STATEFUL_CHAMPION_EFFECTIVE_STATS.json` に保存した。防御は装備外見からではなく職属性から付与する。

## 装備・スキル制御の範囲

装備に所有者ID・職・支給世代・固定スロットを記録。各tickでアイテム種類、属性補正、正確なspell_container、所有者、個数9個を検査する。不足・不正・余剰はマーク済み装備を消して再支給する。古い世代や他人の装備も次の検査で無効化する。地面のチャンピオン装備は標準3ディメンションで回収する。

固定スロットへ入った私物は空きバックパックスロットへ退避する。満杯なら私物を上書きせず観戦状態へ移し通知するので、管理者が整理して再支給する。無関係なチェストや地面のアイテムを一括削除しない。

これはtick単位の整合性回復であり、同tickの受け渡し・カーソル・コンテナを含む完全な複製禁止ではない。チェスト内の古い装備は全走査しない。厳密な不正使用防止にはサーバーのインベントリ操作・発動直前を検査する独自MODが必要。今回は作成していない。

CONTAINEDと管理された装備・空のオフハンドで利用スキルを絞る。任意の追加MODからの全パッシブ効果まで禁止する機構ではない。CDはプレイヤーごとの専用スキルIDを用い、hosting_item=false、haste_affected=false。スキルアイテムの再支給によるCDリセットを呼ばない。

## JSONと表示

既存スキルを参考にstateful専用IDを定義し、ダメージ・回復係数、射程・範囲、CD、詠唱、状態効果時間、近接補正などをJSONで管理。現在はルーン・耐久・空腹の消費なし。詠唱ありには実在するアニメーションを設定し、Phase 0のnullアニメーションによるクラッシュを避ける。

`STATEFUL_CHAMPION_CONFIG.json` と `STATEFUL_PHASE2_TUNE.py` を同梱。`python3 STATEFUL_PHASE2_TUNE.py` は検証のみ、`--apply` は出力パックの属性functionとLoreを再生成する。Minecraftへは自動配置しない。スキルJSONを正とし、IDを変えず本文を調整する方法を推奨。スキルレジストリ変更はワールド再入場で確認し、function変更はreload後に再支給する。

スキル単位の「被弾による詠唱中断」フィールドは今回確認した実装にないため追加していない。架空プロパティでは制御できない。厳密な職別中断規則は将来のサーバー被弾フックと詠唱解除APIを使う開発候補。詳細は職資料を参照。

アイコン用 `stateful_phase2_resources.zip` は16個の既存素材と日本語表示を使用。MC26.2のワールドパック配置は **`resourcepacks/resources.zip`**。最初のワールド直下配置では読まれず、正しい場所へ移動し、再入場後にユーザーがアイコン・日本語名の表示を確認した。標準Spell Engine HUDを利用し、独自HUDは追加していない。素材の権利・参照元はパック内NOTICE.txt。将来の専用サーバーではクライアント側にもこのリソースを配布する。

## 実行済みの確認

- ローカル専用サーバー（26.2、Fabric0.19.3、共通戦闘MOD）で実行した自動・コマンド検証は **59項目すべてPASS**。結果は `STATEFUL_PHASE2_TEST_RESULTS.json`、ログは `work/phase2/evidence/server.log`。
- 4職の最大HP・移動速度・防御・ノックバック耐性、所有者付き9装備、反復変更の非累積、属性復元、装備補修・複製検出・私物退避を確認。
- 同チーム重複拒否、敵チーム同職許可、重複許可設定、未選択・重複編成の開始制御、切断者予約、離脱、trigger、試合中変更拒否、管理者変更を確認。
- 死亡時チケット29、同職維持、TankのHP40・装備付き復活、終了・リセットを確認。Phase 1回帰8項目には6体BOTでの通常3vs3開始、同時死亡の引き分け、安全な限定削除、古い試合の再参加を含む。過去Phase 1全試験の再実行を意味しない。
- クライアントで16種類すべての発動ログを確認。ユーザー報告「スキル使えた、いい感じ」。日本語名・アイコンも再入場後に確認済み。
- 原本statefulは整理後も116ファイルのハッシュ一致。MOD・WorldEdit・ブラシ設定は維持。

## 未検証と手動チェック

Phase 0のユーザーによるFF確認と同ID持ち替えCD確認は過去の確認であり、新しい16スキルすべての効果を数値測定した証拠ではない。次を別途実施する。

|目的|人数・手順|合格条件|
|---|---|---|
|通常・単体・範囲・近接攻撃のFF|1人+赤青BOT。targets→選職→inspectで基準取得→同じスキルを各BOTへ。inspectで再取得|赤HP不変、青HP減少。敵への命中を陽性対照にする|
|炎上・凍結・捕縛・KBのFF|同条件でMeteor、Nova、Net等。HPに加えactive_effects・位置・継続経過をinspect|味方の付随効果・移動なし、敵に対応効果。HPだけで判定しない|
|回復|targets_hurt→Support heal/ultimate→inspect|味方HP増加、敵HP不変。範囲回復の自分も確認|
|防護|Support protectを赤・青へ個別使用し効果をinspect、敵から攻撃|味方だけ防護。Tank guardは自分だけ。防護は割合軽減でなく回数制の効果|
|移動技・場外|Assassin blink/escapeを壁・段差・境界で使用|移動と衝突を確認。マップ外制限は未実装として記録|
|CD|全職で2〜5を発動直後に持ち替え・同ID装備を再支給|同IDがCD中は再発動不可。実測秒数・HUDと照合|
|対人・再接続|2人以上、最終的に人間6人。切断・復活待機中切断・試合終了後再接続|所属・職・復活状態が整合し二重減算なし|
|長時間・後始末|20分試合→終了→再試合、死亡直前後・オフライン状態も試す|属性・HP・CD・召喚物等が次試合へ不適切に残らない|

HP測定は自然回復を止めて行う場合、先に `/gamerule minecraft:natural_health_regeneration` で元値を記録し、必要時だけfalseにして試験後に戻す。今回のパックはこのルールを自動変更しない。無敵時間・防具・防護・命中条件も測定に影響する。

召喚/CLOUD系の味方判定・所有者問題はPhase 0から残るため、今回の16スキルでは採用しない。透明化とNeatのHP表示、壁越し表示の公平性も別途評価が必要。Assassinには透明化を与えていない。新スキル全件のFF、CD秒数、詠唱中断、長期6人実戦、完全な不正防止は完了扱いにしない。

## ディスク整理・引き継ぎ

容量警告を受け、ユーザー許可の範囲で旧MODテスト・Phase 0/1テストワールド、重複バックアップ、停止済み一時サーバー、導入済みjarと同一ハッシュの研究用ダウンロード、変更のない調査用Git履歴を削除した。ソース本文・成果物・現行Phase 2・重要バックアップ・地形関連バックアップは保持。

削除対象の論理容量は約471MiB、整理直後の空きは約1.6GiB。APFS共有やOSの空き回収があるため論理容量と実空き増分は一致しない。詳細一覧は `STATEFUL_CLEANUP.json`。既存原本statefulは絶対に削除対象にしていない。

次段階は16スキルの効果別FF測定、CD/中断方針、チャンピオンの実戦調整、厳密な所有者検査の要否判断。拠点・経済・地形復元・独自HUDは今回実装していない。
