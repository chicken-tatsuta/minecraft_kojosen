# STATEFUL：右クリック通常攻撃

追記（メテオ更新）：危険円用に補助MODを0.1.1へ更新。通常攻撃性能は維持。メイジの既存ウルトだけは後続作業で12発のメテオ・レインへ変更した。[STATEFUL_METEOR.md](STATEFUL_METEOR.md) を参照。本資料の52項目は通常攻撃実装時点の記録。

2026-11-27。Phase 3統合パックを拡張し、4職のスロット1を固有通常攻撃へ変更した。スロット2〜5の既存16スキルJSON、職の属性、チケット・占領処理を維持。Phase 4の資料/パックはこの環境で見つからず、現行Phase 3が既知の実装と一致することを確認してから作業した。未知のPhase 4まで互換確認済みとはしない。

## 配置・バックアップ

- ワールド：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/saves/STATEFUL_BASIC_ATTACKS_20261127`。
- データパック：同ワールドの `datapacks/stateful_basic_attacks`。開発元はこの資料と同じフォルダの `stateful_basic_attacks/`、配布用は `stateful_basic_attacks.zip`。
- アイコン/日本語：同ワールドの `resourcepacks/resources.zip`。配布用 `stateful_basic_attacks_resources.zip`。
- 追加した補助MOD：インスタンスの `mods/stateful-basic-guard-0.1.0+26.2.jar`。ソースは `stateful_basic_guard_source.zip` と `work/basic-attacks/guard/src/`。
- バックアップ：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/basic-attacks-20261127-181705`。原本stateful、保存終了後のPhase 3テストワールド、既存config・modsを保持。
- 原本：`/Users/motok/Library/Application Support/minecraft/saves/stateful`。116ファイルのハッシュ一致。地形・建築物・起動バージョン・WorldEdit・ブラシ設定は変更していない。

Minecraft 26.2 / Fabric 0.19.3 / Java 25 / Spell Engine 1.10.9+26.2。既存MODのjarはすべて導入前と同じSHA-256。追加したのは上記補助MOD1個のみ。

## 使い方

テストワールドで私物を保管し、空のインベントリ・防具・オフハンドで実行する。

```mcfunction
/function stateful:champion/test/enter
/trigger sf2_pick set 1
/function stateful:champion/test/targets
```

1=Assassin、2=Mage、3=Tank、4=Support。**スロット1も右クリック**、2〜5はこれまでの専用スキル。近接ではBOTへ接近して照準を合わせる。通常攻撃は即時、移動速度制限・消費なし。長押し連続発動はSpell Engine側の入力経路を使用。ユーザー実画面で双刃の長押し連続発動と、4職の通常攻撃・武器表示が使用可能と確認された。左クリックは腕が動く場合があるが、サーバーのPlayer.attack入口で通常の近接攻撃を拒否する。

通常の対戦ではPhase 3のsolo→play→game/startなどをそのまま使える。Phase 3と本パックを同時に有効化せず、この統合版1個を使う。既存テストワールドPhase 2/3と原本へのデータパック上書きは行っていない。

## 性能とID

数値はHP単位（2HP=ハート1個）。以下は無防具・追加効果なし・通常の脆弱性補正なしの基準ダメージ。

|職・攻撃|ID|基準ダメージ|基準射程|間隔|対象・見た目|
|---|---|---:|---:|---:|---|
|Assassin 双刃斬|`stateful:assassin/basic_attack`|1.0×2|3|0.45秒=9tick|照準単体、短剣。2撃目は2tick後|
|Mage 魔力弾|`stateful:mage/basic_attack`|2.5|20|0.65秒=13tick|非追尾の小型魔法弾、杖|
|Tank 重槌薙ぎ|`stateful:tank/basic_attack`|3.0/体|4|0.95秒=19tick|前方120度・複数敵、ハンマー|
|Support 光弾|`stateful:support/basic_attack`|1.5|15|0.7秒=14tick|聖属性の非追尾弾、聖杖|

2撃目の内部専用IDは `stateful:assassin/basic_followup`。PASSIVE定義でアイテムからは付与しない。新規通常攻撃4個+内部1個で、既存16アクティブと区別する。

実体は `minecraft:stick`、外見だけ `minecraft:item_model` で既存素材を使う。武器の追加攻撃力や固有右クリック挙動を持ち込まない。

|職|モデル|モーション|
|---|---|---|
|Assassin|`rogues:iron_dagger`|`spell_engine:weapon_twinstrike_slash_1` / `_2`（高速再生）|
|Mage|`wizards:staff_arcane`|`spell_engine:one_handed_projectile_release`|
|Tank|`paladins:iron_great_hammer`|`spell_engine:weapon_one_handed_slam`|
|Support|`paladins:holy_wand`|`spell_engine:one_handed_projectile_release`、聖光の弾/色|

Mageの弾は既存arcane_boltモデル。Supportは `paladins:spell_projectile/lightwell_orb` を小さく再利用する。いずれも導入済みjar内の存在を確認。Supportの最終的なモデル差し替えは外観だけで、最終外観の実画面確認は未検証。スキルアイコンと日本語リソースを追加し、専用HUDやキーバインドは追加していない。

## JSONで変更する箇所

`data/stateful/spell/<職>/basic_attack.json`、双刃2撃目は `assassin/basic_followup.json`。

```json
{
  "active": {"cast": {"duration": 0, "haste_affected": false, "movement_speed": 1}},
  "cost": {"durability": 0, "exhaust": 0,
    "cooldown": {"duration": 0.45, "attempt_duration": 0.45,
      "haste_affected": false, "hosting_item": false}},
  "impacts": [{
    "target_modifiers": [{"execute":"PASS", "modifier":{"critical_chance_bonus":-10000}}],
    "action": {"type":"DAMAGE", "min_power":1, "max_power":1,
      "damage":{"spell_power_coefficient":1, "knockback":0, "bypass_iframes":true}}
  }]
}
```

これは関連フィールドの抜粋。実際にはschool・target・deliver・演出などを含む完全な同梱JSONを編集する。係数はAssassin各1、Mage2.5、Tank3、Support1.5。`min_power=max_power=1` と会心率抑制で、通常攻撃だけは職の魔法攻撃力差や会心でばらつかない初期テスト用にした。防具、耐性、脆弱性、外部MODの追加効果まで無効にする仕組みではない。対Tankなど実対戦のHP減少はこの基準値と異なる。

- `range`：射程。Tankは `target.area.angle_degrees=120`、`vertical_range_multiplier=0.5`、`distance_dropoff=NONE`。この扇形は標準AREA判定であり、厳密な水平平面だけではない。
- `cost.cooldown.duration`：発動成功後のCD。補助MODもこの定義を読み、`max(1, round(秒×20))` tickをサーバーで検査する。
- `attempt_duration`：空振り等の発動試行のCD。durationと同じ値へ揃える。
- CDの時間分解能は1tick=0.05ゲーム秒、Spell EngineはMath.round。20TPS未満では実時間は伸びる。
- `hosting_item=false`、CDグループなし：同じstickを使う他の通常攻撃や、他のスキルのCDをアイテム単位で共有/リセットしない。
- `deliver.projectile.projectile.homing_angle=0` / `homing_angles=[]`：追尾なし。弾速1.5ブロック/tick、拡散0、爆発・範囲衝撃・地形操作なし。
- `release.animation` / `release.visuals` / `release.sound`：既存モーション・斬撃・効果音。
- 双刃2撃目の2tick遅延、同一標的ロック、持ち替え/死亡中止条件は補助MODのPending処理。変更にはソース再ビルドが必要。射程を変える際は補助MODの2撃目距離制限3.0も揃える。

JSON変更は閉じたテストワールドで差し替えて再入場/再起動する。アイテム名・Loreは職別 `function/champion/<職>/items.mcfunction`。所有者検査側は同じディレクトリのcheck。通常攻撃を変更する際はこれらも揃える。以前の `STATEFUL_PHASE2_TUNE.py` はPhase 2出力専用であり、この新パックを自動更新しない。

## 補助MODが必要になった理由と責務

既存の `deliver:MELEE` は内部で `Player.attack` とバニラの近接攻撃力を使う。単に攻撃力を0にすると既存の疾風斬り・六連閃・薙ぎ払いが壊れる。攻撃時だけ属性を戻すデータパック案は左クリックが通る時間窓を作るため採用しなかった。

`PlayerAttackMixin` は、現在のパックで参加登録/試験中のプレイヤーについて、通常のPlayer.attackをサーバーで拒否する。Spell Engineが `activeMeleeSkill` を設定して呼ぶ既存スキルだけは、使用可能な試合状態と所持スキルを確認して許可する。攻撃力属性そのものと既存16スキルは変更しない。

`BasicGuard` は4つの通常攻撃IDに限り、次を検査する。

- 現在の試合がRUNNING、生存、観戦/クリエイティブでない、正式な参加者、復活待機0、試合epoch一致。IDLEのsf2_test試験者は別枠で許可。
- 手のアイテムが本人ID・現在の職・支給世代・slot=0を持つこと。
- Spell Engineのサーバー側所持/CDチェックに加え、最後の成功発動から定義tick数が経過していること。連打・持ち替え・複製・通常の再支給ではこの期限を消さない。
- 双刃の2撃目は同じ標的へ2tick後に実行。Casterの切断、死亡、試合終了、アイテム変更、世代変更、標的死亡、距離3超、視線遮断で中止する。

2撃目は `SpellImpacts.performImpacts` を通すため、同じEntityRelations/FF判定・ダメージ処理を使用。`bypass_iframes=true` と実環境の `spell_engine/server.json5` の `bypass_iframes:true` で、バニラ無敵時間を回避する。設定をfalseへ変えると2連撃の結果が変わるため再検証が必要。

2撃目はSpellCost.consumeやCDクリアを呼ばず、別スキルのCDを変更しない。モーションと斬撃音はそれぞれのrelease定義から2回送る。

MODはデータパックの `sfba_rt/#enabled=1` がない古いワールドでは左クリックを制限しない。起動/reload時はguard_loadedを0へ戻し、補助MODが存在する場合だけheartbeatで1にする。試合のvalidateは補助MOD未検出なら開始を中止する。既存MODを改造するのではなく、別jarとして着脱する。

専用サーバーでは本補助MODをサーバーへ配置する。独自パケット/クライアント機能がなく、接続クライアントにこの補助MODを必須化する構成ではない。シングルプレイの統合サーバーで使うため、今回のクライアントインスタンスにも配置した。Spell Engine/RPG Seriesと表示リソースは従来どおりクライアント側にも必要。

## Phase 0〜3との連携

- hotbar.0を新コンテナへ置換、所有者/職/世代/スロット/個数の検査を更新。他4スキルと防具は維持。
- 復活時の既存loadoutが同じ通常攻撃を再支給する。職・属性の保存/復元方法は維持。
- Mage/Supportの新飛翔体IDをcombat/track・cleanup_hereに追加。現在試合の所有者を確認して登録し、試合終了/resetで回収する。無関係な飛翔体を一括削除しない。
- サーバーのCDを標準Spell Engine HUDへ同期する。短いCDの見やすさは実画面で要確認。
- 拠点人数判定、チケット、HP表示、試合状態、リスポーン地点は従来の処理を呼ぶ。

## テスト結果

ローカル専用Fabricサーバーで **52種類の検証が最終的に全てPASS**。`STATEFUL_BASIC_ATTACKS_TEST_RESULTS.json` と `work/basic-attacks/evidence/server-*.log` に保存。テスト用コマンドは実際の `SpellCastInteractor.requestCast` を呼ぶため、サーバー側の所持・CD・配送処理を通す。実クライアントのマウス入力・通信遅延まで検証した意味ではない。

- 双刃1撃目1.0、2tick後に2撃目1.0。同一標的のみ、2撃目もダメージあり。
- 同一tickの重複要求拒否、Assassin8tickで拒否・9で許可、Mage12/13、Tank18/19、Support13/14の境界。
- アイテム複製/再支給後もCD維持。途中持ち替えで双刃2撃目を中止。
- Mageは即時ダメージなし→弾の着弾で2.5、Supportは1.5。
- Tankは前方の敵2名へ各3.0、同じ範囲の味方は0。側面・背後・4ブロック外を除外。
- 敵への左クリック0。別スキルアイテムを持っても左クリック0。既存近接スキルは攻撃ゲージ回復後に4.5で、今回のガードで壊れていない。
- Assassinの味方指定、Mage/Supportの味方への弾を確認しHP不変。通常攻撃に状態異常はなくKBも0。
- 別スキルへ設定したCDが通常攻撃で消えない。RUNNING中でも復活待機を設定すると発動要求を拒否し、待機解除後は同じActorで発動できる。
- Conquest開始、新しいロードアウト、A占領、実ダメージ死亡とチケット29、復活待機、同じ通常攻撃の再支給、発射済み新弾の終了時回収、FINISHED→IDLE。

初期試験の失敗もログに保存した。修正点は、Mixin専用パッケージと初期化クラスの分離、無効な粒子Shape値の修正、回復効果の残留を避ける測定法、持ち替え後のサーバー側コンテナ更新待ち。既存MELEEはバニラ攻撃ゲージの影響を受けるため、持ち替え直後の低いダメージを今回の退行と誤判定せず、回復後にも再測定した。

## クライアント確認と残る手動チェック

ユーザー確認：双刃の長押し連続発動、4職の通常攻撃と武器表示が使用可能（2026-11-27）。以下は詳細な検証用で、同じ確認を要求するものではない。

|確認|手順・合格条件|
|---|---|
|右クリック長押し|4職のslot1を保持。CD後に繰り返し発動し、押し直し不要か確認。静的にはClientCastControllerのINSTANT入力経路が毎回試行する|
|移動しながら|前後左右移動して発動。不要な減速/ダッシュ強制がなく、命中できる|
|アニメーション|双刃2モーション/2音、ハンマーの重さ、各杖の見た目。連続使用/他スキル切替で破綻しない|
|HUDとリソース|4攻撃の日本語名・アイコン・短いCD表示。外観変更後のSupport弾も確認|
|スキル切替|通常→slot2〜5→通常。発動中断とCDが期待どおり。全16既存スキルを新ガード入りクライアントで再確認|
|壁・遮蔽・射程端|攻撃が壁を越えないか、目線/当たり判定の境界を実マップで確認。基本の射程はエンジンの体積/許容値を含む|
|対人・負荷|人間2名以上でFF/HP/KB、最終的に6名で連続使用・遅延・TPSを測定|
|終了と再接続|途中切断、試合終了後の再接続、複数試合、遠方で未読み込みになった弾の回収|

ユーザーが実画面で双刃の長押し連続発動、4職の通常攻撃と武器の見た目について「いけた」と確認済み。全職の連射間隔・モーション競合・実戦での読みやすさの詳細測定は未検証。空振りしたDIRECT系はSpell Engineの配送成功判定により、発動成功時と同じ演出が出ない場合があり、体感も確認する。高度な改造クライアントによる既存MELEEの専用パケット悪用まで全面監査したものではない。

## 戻し方と今後

戻す場合はMinecraftを終了し、新ワールドを閉じ、補助jarをmods外へ退避する。旧Phase 2/3ワールドはそのまま保持している。今回の新パックを使ったまま補助MODだけ外す運用はしない。原本statefulは作業対象外で復元不要。

Phase 4が別の場所にある場合、その実装との統合は未実施。今後は実画面の入力/演出を確認後、対装甲ダメージ・射程端・全職の通常攻撃DPSを実戦調整する。

## 実装参照

- Spell Engine公式: https://github.com/ZsoltMolnarrr/SpellEngine 。調査ソースsnapshot `d3cba71b726c6fcfb129969f7eeb679faa5ee8ed`、実行/コンパイルは導入済み1.10.9+26.2配布jarを使用。
- `common/src/main/java/net/spell_engine/internals/cost/SpellCooldowns.java`：Math.round(duration×20)、attempt CD。
- `internals/casting/SpellCastInteractor.java`：requestCast・所持/サーバーCD検査。
- `client/casting/ClientCastController.java`、`client/input/SpellHotbar.java`：長押しINSTANT経路。
- `internals/delivery/melee/Melee.java`：既存Player.attack経路。
- `internals/impact/SpellImpacts.java`、`internals/target/EntityRelations.java`：無敵時間・敵味方・ダメージ。
- `work/basic-attacks/guard/src/net/stateful/basic/BasicGuard.java`、`mixin/PlayerAttackMixin.java`：今回追加のサーバー制御。


## 2026-11-28 戦闘改善追記

補助MODの現行版は `stateful-basic-guard 0.2.0+26.2`。通常攻撃4種とメテオの12発・係数2.0・危険円を維持し、スロット2等の役割・命中/回復/防護演出を更新した。操作と今回の試験結果は [STATEFUL_COMBAT_POLISH.md](STATEFUL_COMBAT_POLISH.md)。旧版jarと現行版jarは同時に入れない。
