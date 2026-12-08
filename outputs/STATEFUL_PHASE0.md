# STATEFUL Phase 0 実装・検証記録

作業日: 2026-11-27。これは技術検証パックであり、FF全項目の合格や本番採用の完了を意味しない。

## 環境・配置

Minecraft 26.2 / Fabric Loader 0.19.3 / Java 25。既存のSpell Engine 1.10.9+26.2、Wizards / Rogues / Paladins 3.1.3.003+26.2、Spell Power 1.6.2+26.2、WorldEditと依存MODを維持。

1人でPvPを検証するため **Carpet 26.2+v260616** を1本追加。fabric.mod.json: Minecraft >=26.2 / Loader >=0.19.3 / Java >=25。追加の依存なし。公式Modrinth配布jarをSHA512照合し、公式タグv26.2のPlayerCommand.javaも確認した。プレイヤーBOTはServerPlayerであり、Mob代用より通常PvP判定の検証に適する。外部アカウント・LAN公開は不要。

- 配布: https://modrinth.com/mod/carpet/version/bGrLxJ8v
- ソース: https://github.com/gnembon/fabric-carpet/tree/v26.2
- インストール先: `~/Library/Application Support/minecraft/instances/stateful-worldedit/mods/fabric-carpet-26.2+v260616.jar`
- 既存jarは編集・削除していない。Carpet自体は同じ起動設定で全ワールドに読み込まれるが、本パックは別テストワールドだけに配置。

テストワールド: `/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/saves/STATEFUL_PHASE0_20261127`

バックアップ: `/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/phase0-20261127-113534`

バックアップには元stateful全体、config、mods、launcher_profiles.json、以前のMODテストワールドを含む。元statefulの116ファイルは作業前SHA256を保存し、導入時に一致を確認。テストワールドは新規のフラット地形（床上面y=-60）。本番の地形・建築物をコピーして実験していない。

パックの編集元は `outputs/stateful_phase0/`、実配置は上記ワールド内 `datapacks/stateful_phase0/`。data pack format 107.1。jarのスキル定義はそのまま残し、`data/stateful/spell/` に独自IDで複製している。JSONの再読み込みは通常のfunction `/reload`だけで済むと断定せず、ワールド退出・再入場で動的レジストリを読み直す。

## 最初の使い方

1. 起動設定 `stateful - WorldEdit` から **STATEFUL_PHASE0_20261127** を開く。本番statefulへは入れない。
2. 初回だけ自動でsetup、赤チーム参加、kit、stats、BOT生成を実行。繰り返しkitはインベントリを消さず追加するため、重複に注意。
3. BOTは赤 `SF0_Red` (x=-3,z=8)、青 `SF0_Blue` (x=3,z=8)、ともにy=-60・サバイバル・最大HP80。自分は初期クリエイティブ。被弾試験だけ `/gamemode survival @s` にし、終了後creativeへ戻す。
4. ホットバー1〜9を持ち替え、右クリック。詠唱ありは長押し。基本CD8秒。手ぶらや魔導書を持たず、他の装備・オフハンドを空にして検証。
5. `/function stateful:test/inspect` で両BOTのHP・効果・Fire・座標を読む。検証前後をメモする。`bots_hurt` は支援試験用に両者を12HP傷つける。
6. BOTはワールド退出時に消える。loadから2秒後に生成、8秒後に通常攻撃の自動比較を実行する。`auto_melee` は再実行可能。ポーズ解除が必要。BOT生成は非同期なので、支給直後ではなく数秒待つ。

## コマンド

全て `/function stateful:test/<名前>`。本人に作用するコマンドはプレイヤーとして実行する。コンソールでは `execute as <player> at @s run function ...`。

- `auto_melee`
- `bootstrap`
- `bots`
- `bots_attack`
- `bots_hurt`
- `bots_ready`
- `bots_remove`
- `bots_stop`
- `cleanup`
- `cooldown`
- `duplicate`
- `heal`
- `help`
- `hp`
- `inspect`
- `join_blue`
- `join_red`
- `kit`
- `kit_clear`
- `kit_extra`
- `load`
- `reset`
- `setup`
- `stats`
- `stats_reset`
- `stats_view`
- `tick`

`bots_attack` は両BOTの通常攻撃を20tick間隔で開始する。対象の近くに立ち、`/player SF0_Red look at <x> <目のy> <z>` 等で向きを設定。停止は `bots_stop`。`auto_melee` は赤BOTが青BOTを同チーム→敵チームで殴り、HP差をログ判定する。空振りは敵側をUNCONFIRMEDとする。同チーム側のHP不変だけでは攻撃が当たった証明にならず、続く敵側成功とセットで解釈する。

## スキルアイテム

全て `spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:..."]}`。各アイテム1スキル。`kit`で9個、`kit_extra`で状態異常など6個とルーン32個。各アイテムに `minecraft:custom_data={sf0:1b}` を付け、kit_clearでこのマーカーのアイテムだけ回収。アイテム名でID・種別を確認できる。

|ID|元の実在ID|用途|
|---|---|---|
|`stateful:bolt`|`wizards:arcane_bolt`|単体・ノックバック|
|`stateful:aoe`|`wizards:arcane_explosion`|範囲攻撃|
|`stateful:melee`|`rpg_series:swift_strikes`|近接|
|`stateful:blink`|`wizards:arcane_blink`|瞬間移動|
|`stateful:root`|`rogues:throw_net`|拘束|
|`stateful:defense`|`paladins:divine_protection`|自己防御|
|`stateful:heal`|`paladins:flash_heal`|味方回復|
|`stateful:buff`|`paladins:battle_banner`|支援設置|
|`stateful:summon`|`wizards:frost_elemental`|召喚|
|`stateful:poison`|`wizards:arcane_bolt (visuals)`|poison|
|`stateful:slow`|`wizards:arcane_bolt (visuals)`|slow|
|`stateful:fire`|`wizards:arcane_bolt (visuals)`|fire|
|`stateful:shield`|`wizards:arcane_bolt (visuals)`|shield|
|`stateful:strength`|`wizards:arcane_bolt (visuals)`|strength|
|`stateful:cost`|`wizards:arcane_bolt`|arcane_stoneを1個消費する対照試験|

`CONTAINED`は保持アイテムの能動スキルを絞る。別装備のパッシブやSpell Modifierまで消す機能ではない。テストでは空の防具・オフハンドを使う。本番では装備の支給・持込制御が別途必要。

CDはプレイヤーのSpellCooldownManager内のスキルID単位。`hosting_item:false`、group未設定、haste_affected:falseの8秒で分離。duplicateはboltを別の石の剣にも載せ、同一IDのCD回避を検証する。別IDに複製したスキル同士は共有されない。既存Spell Engine HUDのCDを使い、独自HUDやキーバインドは追加していない。今回の独自IDのアイコン・翻訳リソースは未追加のため、HUDには未翻訳キー・欠落アイコンが出る場合がある。アイテム名と本表で識別する。

## JSON調整項目

- ダメージ: `impacts[].action.damage.spell_power_coefficient`
- 回復: `impacts[].action.heal.spell_power_coefficient`
- 射程: `range`。MELEEのrange_mechanicは武器・プレイヤー属性との関係も試験する。
- 範囲: `target.area`、`area_impact`、設置物は `deliver.clouds[].volume.radius` 等、配送形式ごとに異なる。全てに同じradiusを足さない。
- CD: `cost.cooldown.duration`、`haste_affected`、`hosting_item`、`group`
- 詠唱: `active.cast.duration`。duration>0には有効なcast.animationを残す。CHANNEL等はtypeと専用設定も必要。
- ノックバック: `impacts[].action.damage.knockback`
- 状態異常: `impacts[].action.status_effect.effect_id / duration / amplifier`
- 炎上: `action.fire.duration`。火による後続ダメージ・途中チーム変更は別検証。
- 消費: `cost.item.id / amount / consume`。costだけarcane_stone 1個、他の検証スキルは消費・耐久・空腹コスト0。
- 被弾による詠唱中断: **スキル単位の標準JSONプロパティなし**。架空の設定は追加していない。死・持ち物変更等の中断と普通の被弾は別。必要なら全体ポリシーの再設計または独自MODからSpellCastInteractor.requestClearを呼ぶ方式を検討する。HP監視だけでは吸収・0ダメージ・同tick等を正しく識別できないため、今回は疑似実装しない。

係数等を編集する対照試験では同一JSONの1項目だけを変え、critical等の乱数、対象防御、難易度、距離を固定して複数回比較する。JSONを保存できたことと実機で期待倍率が出たことは区別する。

## 基礎属性と表示

statsは `stateful:phase0` という名前付きadd_value修正値を追加し、stats_resetはそれだけ除去。元のbaseや他MODのmodifierを上書きしない。二重実行は同ID追加エラーになり累積しない。最大HP+20、防御+8、攻撃+3、攻撃速度+1、移動速度+0.03、KB耐性+0.5、entity_interaction_range+1、arcane/fire/frost/healing各+4。stats_viewで実効値を取得。

例: `attribute @s minecraft:max_health modifier add stateful:phase0 20 add_value`
解除: `attribute @s minecraft:max_health modifier remove stateful:phase0`

現在HP/最大HPは本人だけのactionbarに整数で表示（端数は切捨て）。最大HPはattribute getの実効値でありbaseではない。頭上・sidebarに敵HPを常設しないため、このHP表示自体は壁越し索敵・透明化検知に使われない。チーム色やバニラの名前表示は別に残るので実機で確認。seeFriendlyInvisibles=false。状態異常の独自HUDなし。

## FF判定の根拠と限界

Spell Engine `internals/target/EntityRelations.java`: 同じバニラチームでfriendlyFire=falseはALLY、異チームはHOSTILE。ALLYには攻撃不可・支援可、HOSTILEには攻撃可・支援不可。無所属は型別設定のFRIENDLY等になり、同じ挙動ではないので必ずチーム所属を確認する。

SpellImpactsの各impactの判定を経由するDAMAGE / FIRE / STATUS_EFFECT等は、拒否時にそのimpactを実行しない。apply_to_casterなどの自己処理、召喚AI、状態異常の継続tick、外部MODが直接与える効果まで一律保証するものではない。通常攻撃はMinecraft本体のPvP判定。BOTを通常Mobで代用して合格にはしない。

特にFrost Elementalの攻撃主体・owner変換経路、およびPaladinsのLightwellがALLYを回復しない可能性は静的解析上の懸念。今回Lightwellは採用せず、flash_healを味方回復の対照にした。召喚物FFは本番採用のゲートとする。

## リセット・安全範囲

reset: テストmodifier除去、マーカー付きアイテム回収、自分がsf0赤青の場合だけチーム解除、表示タグ解除、テスト用のpoison/slowness/strength/absorption除去、BOT攻撃停止、cleanup実行。cleanupはこの専用ラボ内の `wizards:frost_elemental` と `paladins:battle_banner` を全削除する。必ず専用ワールドで使用する。他のワールドへパックを配らない。防御・拘束などMOD固有のdivine_protection / battle_banner / net_trapもresetで本人から除去する。炎上は最大5秒の終了も待つ。既存効果の完全なスナップショット復元は未実装。元から付与済みの同種バニラ効果は識別できないため、その4効果も検証開始前は無しにする。

BOTは `bots_remove` で別途退出、`bots_stop`で攻撃停止。cleanup/resetはプレイヤーをkillしない。setupはこのラボのPvP・自然湧き・延焼設定と時刻を変更する。resetでそれらを元の値に戻すものではなく、ラボ初期設定として残す。床編集・爆発・地形破壊処理は追加していない。チケット・占領・チャンピオンは未実装。combat/champion/game/ui/fieldは今後の責務分割用で、今回実処理はtest内に限定。

## 実機確認と不具合

- 初回・修正後とも26.2/Fabric0.19.3/Java25でCarpet+既存MODの起動、赤青BOTのログインを確認。
- 修正後11:38:24の同チーム通常攻撃でHP不変、11:38:27の敵通常攻撃でHP減少を自動実測。通常攻撃FFの対照試験は合格。KBや魔法のFF合格とは別。
- 修正後の近接・blink・root・defense成功castログを確認。近接は繰り返し発動しており、同じNPEの再発は現在のログにない。
- 修正後functionの読み込みエラーなし。全JSONの構文と「詠唱ありならanimationあり」の静的チェックが合格。ログと初版クラッシュレポートは work/phase0/evidence/ に保存。
- 独自bolt・aoe・meleeの成功cast advancementログを確認。ただし発動ログは命中・敵味方の合格を示さない。
- ユーザーが近接発動でクラッシュを確認。原因は今回の複製処理で即時近接へ0.8秒詠唱を足し、animation=nullのままだったこと。Spell Engineクライアントがcast.animation.speedを参照しNPE。修正: アニメーションが無いスキルのdurationを0に戻し、全独自JSONを検査。既存jarは変更せず、修正版を配置。
- 初版のHP表示のNBT文字列エスケープがfunction parserでエラー。実効最大HPのscore取得方式へ変更。
- 既存のranged_weapon:haste警告は任意依存未導入に由来。今回追加しない。
- 元の環境で以前確認されたFrost Novaの木→石でCD共有は参考結果。今回の独自ID duplicateの合格とは区別。

未検証: 修正後の全スキル操作・FF全組合せ・消費/係数変更・召喚物・シールド・被弾中断・透明化・CD複製・再ログイン・専用サーバー6人負荷。チェックリストに従い記録する。BOTの通常attack/useはSpell Engineクライアントのキャストパケットを送る保証がなく、BOTを完全な魔法使いAIとして扱わない。人間が発動しBOTを標的にする試験が基本。対人クライアント間同期と6人負荷は将来実プレイヤーで再試験する。

## 次の開発判断

データパックを軸に、制御されたチーム・装備・独自ID・属性の実装を進められる。ただし召喚物FF、状態異常の途中チーム変更、スキル単位の被弾中断は本番仕様に制約が残る。全FF試験が済むまでは本番採用の合格扱いにしない。必要な独自MOD開発はFFで迂回する経路の統一・被弾中断フック等に限定して判断する。

## 参考ソース

- 既存資料: STATEFUL_SKILLS.md / STATEFUL_MOD_REQUIREMENTS.md / STATEFUL_MOD_SETUP.md（同じoutputs）
- https://github.com/ZsoltMolnarrr/SpellEngine/tree/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed
  - common/src/main/java/net/spell_engine/api/spell/Spell.java
  - internals/target/EntityRelations.java / SpellIntents.java
  - internals/impact/SpellImpacts.java
  - internals/container/SpellContainerSource.java / api/spell/container/SpellContainer.java
  - internals/cost/SpellCooldownManager.java / internals/casting/SpellCastInteractor.java
  - entity/SummonedEntity.java / internals/casting/MobCastController.java
- Wizards tag3.1.3.003+26.2-fabric / Rogues同タグ / Paladins同タグ。各jar内部 data/<namespace>/spell/*.json。manifest.jsonに各複製元を記録。
- https://github.com/gnembon/fabric-carpet/blob/v26.2/src/main/java/carpet/commands/PlayerCommand.java

最終のreset追補は `/reload` でfunctionを再読み込みしてから使う。BOT側の効果・HPを完全に戻す場合は bots_remove → bots で作り直す。

## ユーザー実機確認の追記（2026-11-27）

修正後について、ユーザーから「全部スキル使えた」「FF設定も大丈夫だった」と報告を受けた。試したスキルの使用およびFF挙動はユーザー実機確認済みとして記録する。近接スキルの再クラッシュはこの報告では発生していない。

ただし、個々のスキルID・対象・HP実測値・状態異常の有無の詳細は報告されていない。したがってチェックリスト全項目の個別合格には展開しない。継続効果中のチーム変更、召喚物の射線、CD複製、属性リセット、専用サーバー同期・6人負荷等は引き続き個別試験が必要。

## 相手HP表示の追加（2026-11-27）

Neatを追加。公式Modrinth version ID p2EHScB1。掲載版番号は26.2-49-fabricだが、primary jar内部は26.2-50-FABRIC、ファイル名Neat-26.2-50-FABRIC.jar。SHA512照合済み。Fabric Loader>=0.19.0、Cloth Config>=26.2.155、Fabric API>=0.152、Minecraft>=26.2の依存は既存環境で満たす。追加依存なし。クライアント専用なので、将来の専用サーバーにはNeatを配置せず各クライアントへ導入する。

配布: https://modrinth.com/mod/neat/version/p2EHScB1
ソース: https://github.com/VazkiiMods/Neat

設定: config/neat-client.json5。maxDistance=32、maxDistanceWithoutLineOfSight=0、showOnPlayers=true、showMaxHP=true、showCurrentHP=true、showPercentage=true、showFullHealth=true、enableDebugInfo=false。壁越し表示の閾値を0に設定。

既定ブランチのソースとjarは異なるため、jarのNeatRenderStateHandlerのバイトコードで視線判定、プレイヤー表示、isInvisibleTo分岐を確認。HealthBarRenderer等で実効最大HPの参照も確認。透明化した対象でも装備を持つと表示される経路があるため、すべての透明対象が非表示になるとは保証しない。本番仕様の決定前に裸と装備ありの両条件を検証する。

目視テストは未完了。BOTの現在/最大HP80の表示、bots_hurt後の減少、壁による消失、透明化の条件を確認し、inspectによるサーバー実値と比較する。バックアップ情報はwork/phase0/neat-install.jsonに記録。

進捗の補足: 右クリック・独自JSON発動と一般的なFFはユーザー確認済み。元のFrost Novaは持ち替えCD共有確認済みだが独自boltのduplicate試験は残る。ダメージ係数・射程のJSON項目確認とCD変更は実施済みで、定量対照試験は未実施。属性modifier変更・解除は実装済みで全属性の前後照合は残る。スキル単位の被弾詠唱中断は標準JSONでは設定できず未確立。

## HPバーのユーザー実機確認（2026-11-27）

Neat導入後、赤・青BOTの頭上のHPバーと現在HP／最大HPについて、ユーザーから「表示された」と報告あり。相手HP表示は実機確認済み。ダメージ後の数値一致、遮蔽物・透明化の挙動は別途未検証。

## HPバーの目盛りと拡大

2026-11-27、Neatを維持しクライアント追加MOD stateful_neat_ticks 0.1.0+26.2を導入。10HPごとに固定目盛り、plateSize 25→60、barHeight 4→6。詳細・復元方法は同ディレクトリのSTATEFUL_HP_BAR.md。目視確認待ち。

HP目盛りの追記: ユーザーが目盛り表示を確認。線が濃いとの報告によりalphaを230→140へ軽減。バーの長さ・間隔は維持。
