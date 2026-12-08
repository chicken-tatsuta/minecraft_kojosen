> 2026-12-01：アサシンウルトを閃光六連（直線ブリンク＋確定対象への6段）へ変更。詳細 STATEFUL_LIGHTNING_DASH.md。旧MELEEウルトの記述は過去仕様。

> 2026-12-01：近接の射程・判定幅を更新。詳細 STATEFUL_MELEE_HITBOX.md。以下の旧判定値は更新前の記録。

> 2026-12-01：アサシンのスロット4は帰還する投刃の試作へ変更。詳細 STATEFUL_RETURNING_BLADE.md。以下の離脱加速の記述は旧仕様。

> 2026-12-01更新：現行ルールはA/Bの2拠点・100チケット・死亡−2。詳細は STATEFUL_TWO_POINTS.md。以下の過去検証記録は当時の条件。

# STATEFUL チャンピオン設計・調整ガイド

2026-11-28 / Phase 2〜3＋通常攻撃・戦闘改善更新。4職・専用16スキルに右クリック通常攻撃4個を追加。数値は初期テスト値で、最終バランスではない。相手ロールIDによる固定ダメージ倍率は実装していない。

## 通常攻撃更新（現行）

更新版の統合パックは `stateful_basic_attacks/`、仕様・配置・52項目の試験結果・未検証事項は [STATEFUL_BASIC_ATTACKS.md](STATEFUL_BASIC_ATTACKS.md)。旧Phase 2/3を変更した記録と混同せず、実際の新パックを利用する。Phase 4の実装は本環境では未発見。

|職|スキルID|基準ダメージ|射程|間隔|
|---|---|---:|---:|---:|
|Assassin 双刃斬|`stateful:assassin/basic_attack`|1×2、2tick差|3|9tick/0.45秒|
|Mage 魔力弾|`stateful:mage/basic_attack`|2.5|20|13tick/0.65秒|
|Tank 重槌薙ぎ|`stateful:tank/basic_attack`|3、前方120度複数|4|19tick/0.95秒|
|Support 光弾|`stateful:support/basic_attack`|1.5|15|14tick/0.7秒|

HP単位の無防具基準。基本の式は `clamp(Spell Power,1,1) × spell_power_coefficient`、通常攻撃だけ会心を抑制。防具・耐性等は別途作用する。既存16スキルの攻撃力/回復量や属性を変更するものではない。

`data/stateful/spell/<職>/basic_attack.json` の係数・range・cost.cooldown.duration/attempt_durationを編集する。双刃2撃目は `assassin/basic_followup.json`、遅延/中止条件は小さな補助MOD `stateful-basic-guard`。既存MELEEを壊さず左クリックを止めるため、Player.attackの入口だけを検査する。所有者・職・世代・試合状態・待機・間隔もサーバーで確認する。MOD/JSON/リソースの更新方法は上記資料を参照。

スロット2〜5の16個の専用IDを維持。戦闘改善でMageのbolt、Assassinのstrike、Tankのguardの内容を変更した。詳細は [STATEFUL_COMBAT_POLISH.md](STATEFUL_COMBAT_POLISH.md)。新クライアントで双刃の長押し連続発動と、4職の通常攻撃・武器表示をユーザー確認済み。細かなモーション競合と6人実戦は未検証。

## 共通仕様

固有通常攻撃と4スキルをホットバー1〜5へ固定配置。1〜5すべて右クリック（詠唱ありは長押し）。メイジのスロット2は溜めてから離すCHARGE方式。6〜9は現段階では空欄を保ち、オフハンドも空にする。各スキルは `CONTAINED` コンテナに専用IDを1個だけ持つ。通常攻撃のコンテナもCONTAINEDで専用IDを1個持つ。左クリックは補助MODで無効化する。

全武器・防具の `minecraft:attribute_modifiers=[]` で標準装備補正を外し、`minecraft:unbreakable={}` で通常の耐久消費も防ぐ。実効値はチャンピオン属性から管理する。持ち物には本人ID・職ID・支給世代・固定スロット番号を記録する。

以下の実効値は、今回のMOD構成・冒険モード・静止・状態効果なし・当該装備ありでサーバーから測定した値。別MODの追加修正値がある環境では再測定する。モード変更直後にはクリエイティブ射程補正が1tick残る場合があり、測定は2tick待って行った。

属性設定ファイルは `data/stateful/function/champion/<職>/attributes.mcfunction`。元のbase値をstorageへ保存し、職変更・死亡・終了・リセット時に復元してから次の職を適用する。職選択そのものは次試合用に保持し、`champion/reset` または `team/leave` で解除する。

Spell PowerのHaste/会心属性はnativeの100基準。Haste110は魔法系で概ね1.1倍。現在のinnate補正により会心率base100→実効105（5%）、base110→115.5（15.5%）、会心倍率base100→実効150（1.5倍）。Spell Powerの会心と、バニラ通常攻撃・MELEE経路のジャンプ会心は別。近接をこの会心属性だけでランダム会心化する実装ではない。

Pは `SpellPower.getSpellPower(school,caster)` の出力で、基礎値・属性補正・会心・脆弱性等に従う。下表の式は各アクションの基準であり、最終HP減少量を保証しない。敵の防御、無敵時間、防護、凍結の被弾解除、効果の適用上限などがある。

## スキル差し替えと調整

専用IDを維持して `data/stateful/spell/champion/<職>/<スキル>.json` の本文を変える方法を推奨。これなら所有者検査・スロット・CDキーは変更不要。既存JSONを参考にし、CASTER/AIM/AREA、DIRECT/PROJECTILE/METEOR/MELEE等の配送構造も揃える。元ID専用のJavaハンドラを必要とするCUSTOM等は単純複製できるとは限らない。

- ダメージ: `impacts[].action.damage.spell_power_coefficient`
- 回復: `impacts[].action.heal.spell_power_coefficient`
- 近接: `deliver.melee.attacks[].damage_bonus`（0.2は+20%、-0.25は-25%）、attack_speed_multiplier、hitbox
- 射程: `range` / `range_mechanic`。範囲は `target.area`、着弾範囲は `area_impact.radius`
- CD: `cost.cooldown.duration`。全専用スキルでhosting_item=false、haste_affected=false、共有groupなし
- 詠唱: `active.cast.duration`。正の値なら有効なcast.animationを必ず指定する
- 状態効果: `effect_id` / `duration` / `amplifier` / `apply_mode` / `apply_limit`
- ノックバック: `action.damage.knockback`。近接標準攻撃のKB処理は別
- 消費: 初期値はitemなし、durability=0、exhaust=0。バニラの空腹処理は別

スキルJSON変更はワールド退出・再入場を基本とし、動的レジストリが/reloadだけで再読み込みされると仮定しない。functionやLore変更は/reload後に再支給する。

属性をJSON側で編集する場合は、同じoutputsの `STATEFUL_CHAMPION_CONFIG.json` のattributesを変更し、`python3 STATEFUL_PHASE2_TUNE.py --apply` を実行する。スキル性能の正本はデータパック内の各JSONであり、この設計JSONのskills欄は初期構成の参照情報。TUNEは属性functionと、実際のスキルJSONからLoreを更新する。Minecraftへ自動配置はしない。調整後はフォルダ版を配置し、/reload → 試験中ならchampion/test/apply、または次の復活で適用。納品ZIPは納品時点の固定版。

新しいスキルIDへ変える場合はitems、check、cast検知advancement、combatの飛翔体登録対象、manifest、アイコン・翻訳も更新する。属性の種類を追加する場合はcapture/restoreも更新する。既存15属性の数値変更ならそれらの構造変更は不要。

被弾によるスキル単位の詠唱中断は、現在のSpell Engineの標準JSONでは設定できない。架空のinterruptible項目は追加していない。必要なら別途サーバー被弾フックからSpellCastInteractor.requestClearを呼ぶ独自MODが候補だが、今回は開発していない。

## ASSASSIN / アサシン

近接の連撃・瞬間移動・短時間加速で接近と離脱を行う。低HP。対メイジを想定し、タンクの耐久と拘束には弱い設計候補。

|属性|設定base|測定実効値|
|---|---:|---:|
|`minecraft:max_health`|16|16|
|`minecraft:movement_speed`|0.12|0.12|
|`minecraft:armor`|2|2|
|`minecraft:knockback_resistance`|0|0|
|`minecraft:attack_damage`|6|6|
|`minecraft:attack_speed`|5|5|
|`minecraft:entity_interaction_range`|3|3|
|`spell_power:arcane`|1|1|
|`spell_power:fire`|1|1|
|`spell_power:frost`|1|1|
|`spell_power:healing`|1|1|
|`spell_power:haste`|110|110|
|`spell_power:critical_chance`|110|115.5|
|`spell_power:critical_damage`|100|150|
|`spell_power:generic`|100|100|

通常攻撃アイテム: `minecraft:stick`（外見 `rogues:iron_dagger`、ID `stateful:assassin/basic_attack`）。防具: `chainmail` 4部位（全標準属性補正なし）。上表の近接攻撃力は既存MELEEスキル用として維持。通常攻撃のダメージは専用JSONの固定係数で管理し、左クリックでは与えない。

本格的なパッシブは未実装。`champion/assassin/passives.mcfunction` に独立フックを置き、試合復活・試験適用・管理者強制変更の後処理から呼ぶ。

### スロット2: 影襲

|項目|内容|
|---|---|
|専用ID|`stateful:champion/assassin/strike`|
|複製元|`rogues:shadow_step` のBEHIND_TARGET処理と煙・効果音|
|効果|敵の背後へ移動。追加の状態効果・直接ダメージなし。通常攻撃やウルトへつなぐ|
|射程|12ブロック、照準対象1体必須。味方は対象外|
|CD / 基準詠唱|10秒 / 0.25秒。cast側は通常の学校補正に従う|
|消費|ルーン・耐久・空腹のSpell Engineコストなし|
|設定|`data/stateful/spell/champion/assassin/strike.json`|

ウルトの6連撃は維持し、0.6秒の予備詠唱・紫の円・開始音を追加。影渡りは従来の前方移動として残す。

### スロット3: 影渡り

|項目|内容|
|---|---|
|専用ID|`stateful:champion/assassin/blink`|
|複製元|`wizards:arcane_blink` / Blink|
|効果|前方へ瞬間移動|
|計算式|ダメージ・回復量なし。移動または状態効果。|
|射程・範囲|基準 range=0 / 移動距離 10|
|CD|8秒（Haste補正なし）|
|基準詠唱|0秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|専用DAMAGE係数なし。元処理に従う|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/assassin/blink.json`|

### スロット4: 離脱加速

|項目|内容|
|---|---|
|専用ID|`stateful:champion/assassin/escape`|
|複製元|`rogues:charge` / Charge|
|効果|3秒間の移動速度強化。`rogues:charge` 3秒 / amplifier 0|
|計算式|ダメージ・回復量なし。移動または状態効果。|
|射程・範囲|基準 range=0|
|CD|12秒（Haste補正なし）|
|基準詠唱|0秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|専用DAMAGE係数なし。元処理に従う|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/assassin/escape.json`|

### スロット5: 六連閃

|項目|内容|
|---|---|
|専用ID|`stateful:champion/assassin/ultimate`|
|複製元|`rpg_series:swift_strikes` / Swift Strikes|
|効果|高速の6連続近接攻撃|
|計算式|各命中の基準 = 攻撃力 × 0.65、6段。バニラ攻撃のクールダウン・防御・会心等が別途適用。|
|射程・範囲|近接射程属性に従う（設定値 3）|
|CD|30秒（Haste補正なし）|
|基準詠唱|0.6秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|専用DAMAGE係数なし。元処理に従う|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/assassin/ultimate.json`|

調整が必要な点: 実戦DPS・拘束連鎖・支援の回復総量・距離境界・三すくみの実効性は未確定。役割の設計意図と対人バランスの検証結果を混同しない。

## MAGE / メイジ

魔力弾・範囲攻撃・凍結・隕石雨で遠距離から圧力をかける。タンクを射程差で削る設計候補。

|属性|設定base|測定実効値|
|---|---:|---:|
|`minecraft:max_health`|20|20|
|`minecraft:movement_speed`|0.1|0.1|
|`minecraft:armor`|2|2|
|`minecraft:knockback_resistance`|0|0|
|`minecraft:attack_damage`|2|2|
|`minecraft:attack_speed`|3|3|
|`minecraft:entity_interaction_range`|3|3|
|`spell_power:arcane`|6|6|
|`spell_power:fire`|6|6|
|`spell_power:frost`|6|6|
|`spell_power:healing`|1|1|
|`spell_power:haste`|110|110|
|`spell_power:critical_chance`|100|105|
|`spell_power:critical_damage`|100|150|
|`spell_power:generic`|100|100|

通常攻撃アイテム: `minecraft:stick`（外見 `wizards:staff_arcane`、ID `stateful:mage/basic_attack`）。防具: `leather` 4部位（全標準属性補正なし）。上表の近接攻撃力は既存MELEEスキル用として維持。通常攻撃のダメージは専用JSONの固定係数で管理し、左クリックでは与えない。

本格的なパッシブは未実装。`champion/mage/passives.mcfunction` に独立フックを置き、試合復活・試験適用・管理者強制変更の後処理から呼ぶ。

### スロット2: 魔力貫通砲

|項目|内容|
|---|---|
|専用ID|`stateful:champion/mage/bolt`|
|複製元|`wizards:arcane_bolt` のモデル・音・弾処理|
|効果|溜めて離す直線弾。最大3体を貫通。追尾なし。壁・床の着弾時だけ小範囲攻撃|
|計算式|直撃 `1.4 × P(arcane) × charge倍率`、壁着弾 `0.55 × P × charge倍率 × 距離減衰`。会心・防御前|
|射程・範囲|通常24→満充填30、壁着弾半径2.5。地形破壊なし|
|CD / 基準詠唱|6秒 / CHARGE 1.2秒、Haste補正なし。25%未満は不発|
|充填倍率|`0.3 + 0.7 × EASE_IN_QUAD(充填率)`。満充填1.0|
|KB係数|直撃0.2、壁着弾0.3|
|消費|ルーン・耐久・空腹のSpell Engineコストなし|
|設定|`data/stateful/spell/champion/mage/bolt.json`、`combat/arcane_burst.json`、補助MOD `ProjectileBlockMixin`|

通常攻撃の魔力弾は変更しない。スロット2は右クリック長押し→離す。人やエンティティに当たっただけでは小爆発しない。

### スロット3: 魔力爆発

|項目|内容|
|---|---|
|専用ID|`stateful:champion/mage/explosion`|
|複製元|`wizards:arcane_explosion` / Arcane Explosion|
|効果|周囲への範囲攻撃|
|計算式|基準ダメージ = 1 × P（spell_power:arcane）。防御・会心・耐性前。|
|射程・範囲|周囲範囲の基準 range=5 / area={"vertical_range_multiplier": 0.5}|
|CD|8秒（Haste補正なし）|
|基準詠唱|1秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|0.8|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/mage/explosion.json`|

### スロット4: 氷縛

|項目|内容|
|---|---|
|専用ID|`stateful:champion/mage/root`|
|複製元|`wizards:frost_nova` / Frost Nova|
|効果|周囲へダメージと短時間の凍結。`wizards:frozen` 2.5秒 / amplifier 1。適用条件: 対象最大HP ≤ 60 + 4 × 非会心P|
|計算式|基準ダメージ = 0.2 × P（spell_power:frost）。防御・会心・耐性前。|
|射程・範囲|周囲範囲の基準 range=5 / area={"vertical_range_multiplier": 0.5}|
|CD|12秒（Haste補正なし）|
|基準詠唱|0.5秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|0.8|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/mage/root.json`|

### スロット5: メテオ・レイン

|項目|内容|
|---|---|
|専用ID|`stateful:champion/mage/ultimate`|
|複製元|`wizards:fire_meteor` / Meteor|
|効果|12発の隕石雨（中心3＋周囲9）。0.2秒間隔、散布半径8、落下高24、外見2.8倍、着弾前の危険円|
|計算式|1発の基準ダメージ = 2.0 × P（spell_power:fire）。防御・会心・耐性前。|
|射程・範囲|基準 range=40 / 着弾範囲 radius=4.5 / {"distance_dropoff": "SQUARED"}|
|CD|30秒（Haste補正なし）|
|基準詠唱|1.6秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|0.35|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/mage/ultimate.json`|

調整が必要な点: 実戦DPS・拘束連鎖・支援の回復総量・距離境界・三すくみの実効性は未確定。役割の設計意図と対人バランスの検証結果を混同しない。

## TANK / タンク

HP40・防御10・KB耐性60%。薙ぎ払い、投網、8秒の護陣、範囲凍結で味方を守る。

|属性|設定base|測定実効値|
|---|---:|---:|
|`minecraft:max_health`|40|40|
|`minecraft:movement_speed`|0.085|0.085|
|`minecraft:armor`|10|10|
|`minecraft:knockback_resistance`|0.6|0.6|
|`minecraft:attack_damage`|4|4|
|`minecraft:attack_speed`|3|3|
|`minecraft:entity_interaction_range`|3.5|3.5|
|`spell_power:arcane`|1|1|
|`spell_power:fire`|1|1|
|`spell_power:frost`|3|3|
|`spell_power:healing`|1|1|
|`spell_power:haste`|100|100|
|`spell_power:critical_chance`|100|105|
|`spell_power:critical_damage`|100|150|
|`spell_power:generic`|100|100|

通常攻撃アイテム: `minecraft:stick`（外見 `paladins:iron_great_hammer`、ID `stateful:tank/basic_attack`）。防具: `iron` 4部位（全標準属性補正なし）。上表の近接攻撃力は既存MELEEスキル用として維持。通常攻撃のダメージは専用JSONの固定係数で管理し、左クリックでは与えない。

本格的なパッシブは未実装。`champion/tank/passives.mcfunction` に独立フックを置き、試合復活・試験適用・管理者強制変更の後処理から呼ぶ。

### スロット2: 薙ぎ払い

|項目|内容|
|---|---|
|専用ID|`stateful:champion/tank/sweep`|
|複製元|`rpg_series:swift_strikes` / Swift Strikes|
|効果|正面の近接範囲攻撃|
|計算式|各命中の基準 = 攻撃力 × 1.2、1段。バニラ攻撃のクールダウン・防御・会心等が別途適用。|
|射程・範囲|近接射程属性に従う（設定値 3.5）|
|CD|5秒（Haste補正なし）|
|基準詠唱|0秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|専用DAMAGE係数なし。元処理に従う|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/tank/sweep.json`|

### スロット3: 捕縛網

|項目|内容|
|---|---|
|専用ID|`stateful:champion/tank/net`|
|複製元|`rogues:throw_net` / Throw Net|
|効果|敵1人を短時間拘束。`rogues:net_trap` 2秒 / amplifier 0。適用条件: 対象最大HP ≤ 100 + 2 × 非会心P|
|計算式|基準ダメージ = 0.1 × P（spell_power:physical_melee）。防御・会心・耐性前。|
|射程・範囲|基準 range=10|
|CD|10秒（Haste補正なし）|
|基準詠唱|0.45秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|0.1|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/tank/net.json`|

### スロット4: 護陣

|項目|内容|
|---|---|
|専用ID|`stateful:champion/tank/guard`|
|複製元|`paladins:barrier` / Barrier|
|効果|その場に8秒間の護陣。味方の対象ダメージ・有害効果を防ぎ、敵を押し出す|
|範囲|range=4からnative幅8×高さ4のヒットボックス。厳密な円形判定ではない|
|CD / 基準詠唱|18秒 / 0.6秒|
|KB|敵への押出しはPaladinsのbarrier_knockback_strength。KB耐性が作用|
|防護対象|`#paladins:barrier_protects` と `LivingEntityImmunity` の仕様。対象外のダメージまで完全無敵にはならない|
|消費|ルーン・耐久・空腹のSpell Engineコストなし|
|設定|`data/stateful/spell/champion/tank/guard.json`|

設置者の死亡・試合終了・職変更・試験退出時は本人のSTATEFUL護陣だけを補助MODで除去する。無関係なエンティティは除去しない。

### スロット5: 氷結領域

|項目|内容|
|---|---|
|専用ID|`stateful:champion/tank/ultimate`|
|複製元|`wizards:frost_nova` / Frost Nova|
|効果|広い範囲への凍結と妨害。`wizards:frozen` 3秒 / amplifier 1。適用条件: 対象最大HP ≤ 60 + 4 × 非会心P|
|計算式|基準ダメージ = 0.2 × P（spell_power:frost）。防御・会心・耐性前。|
|射程・範囲|周囲範囲の基準 range=7 / area={"vertical_range_multiplier": 0.5}|
|CD|30秒（Haste補正なし）|
|基準詠唱|0.8秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|0.8|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/tank/ultimate.json`|

調整が必要な点: 実戦DPS・拘束連鎖・支援の回復総量・距離境界・三すくみの実効性は未確定。役割の設計意図と対人バランスの検証結果を混同しない。

## SUPPORT / サポート

単独火力を低くし、味方回復・1回防護・範囲回復を提供する。三すくみの外側の支援役。

|属性|設定base|測定実効値|
|---|---:|---:|
|`minecraft:max_health`|24|24|
|`minecraft:movement_speed`|0.1|0.1|
|`minecraft:armor`|4|4|
|`minecraft:knockback_resistance`|0.1|0.1|
|`minecraft:attack_damage`|2|2|
|`minecraft:attack_speed`|3|3|
|`minecraft:entity_interaction_range`|3|3|
|`spell_power:arcane`|2|2|
|`spell_power:fire`|1|1|
|`spell_power:frost`|1|1|
|`spell_power:healing`|6|6|
|`spell_power:haste`|110|110|
|`spell_power:critical_chance`|100|105|
|`spell_power:critical_damage`|100|150|
|`spell_power:generic`|100|100|

通常攻撃アイテム: `minecraft:stick`（外見 `paladins:holy_wand`、ID `stateful:support/basic_attack`）。防具: `golden` 4部位（全標準属性補正なし）。上表の近接攻撃力は既存MELEEスキル用として維持。通常攻撃のダメージは専用JSONの固定係数で管理し、左クリックでは与えない。

本格的なパッシブは未実装。`champion/support/passives.mcfunction` に独立フックを置き、試合復活・試験適用・管理者強制変更の後処理から呼ぶ。

### スロット2: 護身弾

|項目|内容|
|---|---|
|専用ID|`stateful:champion/support/bolt`|
|複製元|`wizards:arcane_bolt` / Arcane Bolt|
|効果|低威力の遠距離攻撃|
|計算式|基準ダメージ = 0.5 × P（spell_power:arcane）。防御・会心・耐性前。|
|射程・範囲|基準 range=24|
|CD|3秒（Haste補正なし）|
|基準詠唱|0.6秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|0.6|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/support/bolt.json`|

### スロット3: 応急治療

|項目|内容|
|---|---|
|専用ID|`stateful:champion/support/heal`|
|複製元|`paladins:flash_heal` / Flash Heal|
|効果|味方1人を回復。対象なしなら自己回復|
|計算式|要求回復量 = 1.2 × P（healing）。実回復量は不足HP以下。|
|射程・範囲|基準 range=16|
|CD|5秒（Haste補正なし）|
|基準詠唱|0.5秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|専用DAMAGE係数なし。元処理に従う|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/support/heal.json`|

### スロット4: 守護の祝福

|項目|内容|
|---|---|
|専用ID|`stateful:champion/support/protect`|
|複製元|`paladins:divine_protection` / Divine Protection|
|効果|狙った味方への防御強化。`paladins:divine_protection` 5秒 / amplifier 0|
|計算式|ダメージ・回復量なし。移動または状態効果。|
|射程・範囲|基準 range=16|
|CD|12秒（Haste補正なし）|
|基準詠唱|0.5秒。実効時間は学校のHaste等に従う。近接の連撃アニメーション時間は別|
|KB係数|専用DAMAGE係数なし。元処理に従う|
|消費|ルーン・Spell Engine耐久/空腹コストなし、装備Unbreakable|
|設定|`data/stateful/spell/champion/support/protect.json`|

### スロット5: 救済の環（追加HP）

|項目|内容|
|---|---|
|専用ID|`stateful:champion/support/ultimate`|
|効果|自分と半径8の味方に黄色い追加HP20（ハート10個）。通常HPを回復する効果から変更|
|時間|発動後3秒維持、以後0.1秒（2tick）ごとに残量から1減衰。被弾時は追加HPを先に消費|
|CD / 詠唱|30秒 / 基準1秒。従来の詠唱・演出を再利用|
|解除|受けた本人の死亡・職変更・試合終了・退出時。職や試合の世代を照合|
|重ねがけ|既存のこのウルト分を除いて20へ再付与。加算しない|
|補正|追加HPは固定20。Spell Power・会心で増えない|
|設定|`data/stateful/spell/champion/support/ultimate.json` と補助MOD `DecayingWard.java`|

実装・試験結果は [STATEFUL_SUPPORT_WARD.md](STATEFUL_SUPPORT_WARD.md)。補助MODは0.3.0+26.2が必要。通常の単体回復（スロット3）は維持。

## 初期構成で除外したもの

召喚物・設置型魔法・Lightwellは、所有者/ALLY判定やFFの懸念が残るため含めない。アサシンは透明化の代わりに加速で離脱する。現在のNeatには透明でも装備が見える条件でバーを出す経路があり、完全隠密との相性を別途検証する必要がある。

frozenは移動妨害・被弾による減少/解除・frost脆弱性を持つMOD効果。表示上のdurationだけで全時間拘束できるとは限らない。divine_protectionは初期amplifier0の1回分防護で、5秒間一定割合軽減するバフではない。Protection APIの消費/例外に従う。

## 確認範囲

サーバーで4職の属性・固定スロット・所有者・復活・リセットを検証。人間クライアントのログで16専用スキルすべての成功castを確認し、ユーザーも「スキル使えた、いい感じ」と報告。各castが敵味方双方へ正しい量で命中したことまでは示さない。各スキルの個別FF・KB・状態効果・回復先・境界・CDの実測はPHASE2資料の手動表で別確認する。


## ウルト後の6秒バフ（2026-11-30）

4職に指定色の自己強化を追加。アサシン水色・メイジ赤・タンク緑・サポート黄色。数値、7tickへの丸め、CD対象、解除条件、実行済み試験は [STATEFUL_ULTIMATE_BUFFS.md](STATEFUL_ULTIMATE_BUFFS.md)。補助MODは0.4.0+26.2。サポートの追加HP20は回復能力の増幅対象外。
