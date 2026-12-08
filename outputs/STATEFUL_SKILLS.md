# STATEFUL：スキル調査（Minecraft 26.2 / Fabric Loader 0.19.3）

調査日：2026-11-25（日本時間）。Minecraftへの導入・ワールドや設定の変更は一切実施していない。ダウンロード先はこの作業フォルダの `work/stateful-skills/` のみ。

## 結論と調査範囲

4 MODすべてに26.2/Fabric版がある。指定Loaderの依存条件は満たすが、依存MOD一式を揃えた起動・PvP実戦は未検証。「対応メタデータ確認」と「動作保証」は区別する。

対象jarの `data/*/spell/**/*.json` 全62件を列挙：Spell Engineの共通武器スキル10、Wizards 25、Rogues 12、Paladins 15。Paladinsの1件は召喚物専用の `lightwell_heal`。名称はjar内en_us/ja_jpを使用。別MODのスキルツリー、装備パッシブ、エンチャント、状態効果は独立した詠唱スキルとして水増しせず、関連するスキルの効果として記載した。

## 1. 取得物と互換性

| MOD | jar内version | Modrinth版・配布日UTC | Fabric Loader条件 | Java条件 | 固定ソースcommit |
|---|---|---|---|---|---|
| SpellEngine | `1.10.9+26.2` | [1.10.9+26.2-fabric](https://modrinth.com/mod/spell-engine/version/QBsRwj9A) / 2026-09-29 | `>=0.19.3` | `>=25` | `d3cba71b726c6fcfb129969f7eeb679faa5ee8ed` |
| Wizards | `3.1.3.003+26.2` | [3.1.3.003+26.2-fabric](https://modrinth.com/mod/wizards/version/P9kBKtsV) / 2026-09-29 | `>=0.19.3` | `>=25` | `92265e6a66f16fba1aa301484d38f994542f541f` |
| Rogues | `3.1.3.003+26.2` | [3.1.3.003+26.2-fabric](https://modrinth.com/mod/rogues-and-warriors/version/rlNs4IpI) / 2026-09-29 | `>=0.19.3` | `>=25` | `04a56dbb00c81899341780549ef6513458950216` |
| Paladins | `3.1.3.003+26.2` | [3.1.3.003+26.2-fabric](https://modrinth.com/mod/paladins-and-priests/version/efOiZaIv) / 2026-09-29 | `>=0.19.3` | `>=25` | `f2a63f659556417dc099576c61e3ee808cf022ca` |

最新の26.3版やGitHubブランチ先端ではなく、26.2/Fabric向けの選択jarを基準にした。4リポジトリを該当リリースタグへ固定し、生成済みspell JSONを構造比較したところ、**62/62件がjarと一致**した。Java実装はこの固定commitを参照（全クラスのバイトコード同一性までは検証していない）。

### 必須依存（各jarのfabric.mod.json）

- **SpellEngine**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`fabric-api *`、`java >=25`、`cloth-config >=26.2.155`、`player_animation_library *`、`spell_power >=1.6.1+26.2`。
- **Wizards**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`fabric-api *`、`java >=25`、`armor_model_api >=1.1.0+26.2`、`spell_engine >=1.10.5+26.2`、`runes >=1.3.2+26.2`、`structure_pool_api *`。
- **Rogues**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`java >=25`、`fabric-api *`、`armor_model_api >=1.1.0+26.2`、`spell_engine >=1.10.5+26.2`、`structure_pool_api *`。
- **Paladins**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`armor_model_api >=1.1.0+26.2`、`spell_engine >=1.10.5+26.2`、`spell_power *`、`runes >=1.3.2+26.2`、`structure_pool_api *`、`fabric-api *`、`java >=25`。

これは直接依存の一覧。依存先にも依存があり得る。Player Animation Library等の26.2版・推移依存の組合せは今回インストール検証していない。古い紹介ページのTrinkets等の記述より、選択jarのメタデータを優先する。

### 取得jarの検証情報

- `spell_engine-fabric-1.10.9+26.2.jar`： [配布jar](https://cdn.modrinth.com/data/XvoWJaA2/versions/QBsRwj9A/spell_engine-fabric-1.10.9%2B26.2.jar)。SHA-512はModrinth公開値とダウンロード実体が一致。`9210a8348b89cbb999d81aa96b1bafaacc287dc5a820ce75d9a33a162bf9ed0f7ddc5a408ce11147f6dfdc6f4ede46f9a027c43bc44fccb8e3d61db862a48f92`。
- `wizards-fabric-3.1.3.003+26.2.jar`： [配布jar](https://cdn.modrinth.com/data/NkGaQMDA/versions/P9kBKtsV/wizards-fabric-3.1.3.003%2B26.2.jar)。SHA-512はModrinth公開値とダウンロード実体が一致。`8e4dc5d383b032ee5487e774203e1c9030ee7e8ed2cf3ded12db76abf291862aa97f40c170975a78e7ca516a541dee51b15e9559273012483ee1b5a1d0498d5f`。
- `rogues-fabric-3.1.3.003+26.2.jar`： [配布jar](https://cdn.modrinth.com/data/3MKqoGuP/versions/rlNs4IpI/rogues-fabric-3.1.3.003%2B26.2.jar)。SHA-512はModrinth公開値とダウンロード実体が一致。`e4fb7e9db8d0c31a5e50d5f0401b13d7c3ec4f203f512f68fbf8bbe262dcd9b2736203239dc6c07f50cc3ff30659bad80699323c5b7358f396742a7438d2339f`。
- `paladins-fabric-3.1.3.003+26.2.jar`： [配布jar](https://cdn.modrinth.com/data/FxXkHaLe/versions/efOiZaIv/paladins-fabric-3.1.3.003%2B26.2.jar)。SHA-512はModrinth公開値とダウンロード実体が一致。`237dc9e2cbcb28c4a1b02a73a14afd5b062ec23dce486b18d3f391d3cbc2cc9e760cff226efef1a267b6cc5f4b2c1ced3276c3912a1bd3e8d78e36eb540f8dca`。

## 2. 数値の読み方・共通計算式

数値は装備・スキルツリー・設定による追加補正がない基準値。HPポイント表記で2ポイント=ハート1個。時間は秒、ゲーム内tickは通常20tick/秒。TPS低下時の実時間は別。省略項目はschemaで既定値を確認し、未確認を0と扱わない。主な既定値はDAMAGE/HEAL係数1、status_effect持続10秒・amplifier0・apply_mode SET、FIRE持続2秒、stash持続10秒、クラウド攻撃間隔5tick。クラウド寿命は活動期間で、spawn_ticks/despawn_ticksは別に加わる。

- `P_s`：属性sのSpellPower非クリティカル値。impactごとにpower_blend・条件付きpower_modifierを適用した後、action.min_power/max_power（既定1〜999999）で基礎値をclampする。以下のD/H式はこの解決後の値を使う。`physical_melee`は近接攻撃属性、`physical_melee_dual`は両手合算評価、`health`は最大HP属性。単純な武器説明文の攻撃力とは必ずしも同じでない。
- `Q_s=P_s×(1+脆弱性のpowerBaseMultiplier)×crit倍率`。crit倍率は通常1、確率判定成功時はcriticalDamage＋対象脆弱性bonus。確率はcriticalChance＋脆弱性chance bonus。個々の装備で変動するため固定ダメージに換算しない。
- **`D[s](c)=c×Q_s×C×F×G`**：防御処理前の1対象・1命中のSpell DAMAGE。実HP減少はMinecraftの防具・耐性・無敵・ダメージタグ・他MOD・被ダメージ属性等に依存し、未検証。
- **`H[s](c)=c×Q_s×C×F×G`**：1対象・1命中のHEAL。チャネルとして扱われる場合はさらにSpellPower hasteが掛かる実装。最大HPによる打ち止めあり。HEAL側のQは対象脆弱性を使わない。
- `C`：通常1。チャネルは基準持続時間T÷配信回数N（秒）。例：Holy Lightは5÷25=0.2なので、1命中はD_healing(0.8)=基準0.16P、H_healing(0.4)=基準0.08P（haste=1、critなし）。0.8Pを25回与える解釈は誤り。
- `F`：距離減衰なしは1、SQUAREDはmax(0,1−距離²/半径²)。当たり判定や中心位置の詳細はdelivery側も参照。
- `G`：CHARGEの出力は1−output_scaling×(1−curve(充填率))。未記載output_scaling=1。最低充填率の既定0.2未満では不発。range_add等のボーナスもcurveに比例。
- `V`：通常の近接攻撃処理による1打撃。MELEE技能はplayer.attack経由で、武器攻撃属性に(1+damage_bonus+技能追加補正)を乗算。通常近接crit・攻撃チャージ・エンチャント・防具・当たり判定等は別。両手技能はdual/single power比の追加倍率あり。JSONのimpactsが空でも0ダメージではない。
- `power_blend`：主属性の重み1と追加属性の重みwによる重み付き平均。w=1/3なら0.75×主属性+0.25×追加属性。crit chance/damageもtrue指定された要素だけ同じ混合をする。
- 状態効果amplifierは0始まり。`a=amplifier+floor(amplifier_power_multiplier×P)`。SETは正のcapで制限、ADDは初回max(増分−1,0)、既存なら既存a+増分をcapで制限。実段階数はa+1。capのpower補正もあり。
- `apply_limit`は対象の**最大HP**がhealth_base+P×spell_power_multiplier以下の場合に状態効果を許可する条件。現在HP条件ではない。拘束時間は被弾解除等で短くなり得る。
- 詠唱時間の基準値はhasteで短縮。CDも既定ではhasteで短縮し、cooldownDeductionの補正が先行する。`proportional=true`は進行率に比例してCDを設定する。丸めは20tick基準。
- cost.itemの既定amount=1・consume=true。成功した通常詠唱の終了時に消費する。チャネルは各配信ごとにルーン1個と断定しない。Creativeや設定で免除される。cost.durabilityの既定1、cost.exhaustの既定0.1も存在。
- スキル名や翻訳の「秒間ダメージ」表示とraw係数を混同しない。複数弾・貫通・反射・重複クラウドの総ダメージは命中状況依存で、実測なしには確定しない。

根拠：[Spell.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/Spell.java)、[SpellImpacts.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/impact/SpellImpacts.java)、[SpellParameters.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/SpellParameters.java)、[SpellExecution.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/SpellExecution.java)、[Melee.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/delivery/melee/Melee.java)、[ExternalSpellSchools.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/ExternalSpellSchools.java)、[SpellCost.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/cost/SpellCost.java)。
SpellPower補助ソースは公式`SpellPower`の`1.6.1+26.2-fabric`タグ、`common/src/main/java/net/spell_power/api/SpellPower.java`を参照。依存jar自体の起動検証はしていない。

## 3. PvP判定：全スキルに共通する条件

**チーム未設定のまま3vs3に利用できるとは限らない。** `ServerConfig.player_relations["minecraft:player"]`の既定はFRIENDLY。FRIENDLYには単体有害アクションが許可される一方、範囲有害アクションは許可されず、味方扱いの回復・結界保護も通る。ただしチーム判定がこれより優先される。両者にvanillaチームがあり別チームならHOSTILE、同チームかつfriendlyFire=falseならALLY。同チームでfriendlyFire=trueならplayer_relation_to_teammates（既定FRIENDLY）。片方でもチームなしならこの判定を抜け、上記の型別設定に進む。

STATEFUL導入を検討する場合の設計案：全6人を赤青チームに加入させ、両チームのfriendlyFire=falseを確認する。これでコード上は味方ALLY・敵HOSTILEになる。チーム未所属者を対戦に混ぜない。型別minecraft:playerをHOSTILEへ変更する案は未所属者との交戦も意図する場合だけ検討し、通常のチーム戦に必須とはしない。これは**提案のみで未適用**。PvP有効設定、チーム加入・離脱・観戦者・召喚主の関係、命中後のdamage処理も別途実戦確認が必要。

| 関係 | 単体有害 | 範囲有害 | 単体回復/強化 | 範囲回復/強化 |
|---|---|---|---|---|
| ALLY | 不可 | 不可 | 可 | 可 |
| FRIENDLY | 可 | 不可 | 可 | 可 |
| HOSTILE | 可 | 可 | 不可 | 不可 |

以下の「条件付き可」はこのコード上の経路があるという意味で、ゲーム内PvP検証済みという意味ではない。ステルスは他プレイヤー視点での装備・名札表示、拘束は入力禁止・解除条件、召喚は自動索敵を個別テストする。

根拠：[EntityRelations.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/target/EntityRelations.java)、[ServerConfig.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/config/ServerConfig.java)。

## 4. 全62スキル一覧

各スキルの「詳細パラメータ」は見た目・音を省いた、性能に関係するjarの値。特に状態効果の時間・上限・対象条件、チャージ、近接hitbox、召喚属性を参照する。編集方法は各節と第5章を併用。sourceリンクはjarと一致した固定commitの生成JSON。

### 4.1 SpellEngine（10件）


#### `rpg_series:cleave` — 薙ぎ払い / Cleave

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 薙ぎ払い / Cleave |
| スキルID・系統 | `rpg_series:cleave` / `spell_power:physical_melee` / tier=1 |
| 効果 | 周囲を旋回して斬る範囲攻撃。 |
| ダメージ・回復式 | D[physical_melee](1) |
| 射程 | 基準range=0ブロック＋entityInteractionRange（通常プレイヤー基準3、装備等で可変） |
| 効果範囲 | 自分中心：水平R×1、垂直R×0.5、自分除外 |
| 詠唱 | 即時（duration既定0）＋配信遅延2tick。実時間はhaste等で変動。 |
| クールダウン | 基準8秒、haste適用が既定、共有group=`weapon`、試行時CD 0.5秒。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 斧系。`Weapons.java`の既定割り当て。対象MOD外・バニラはfallback設定次第。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク／アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rpg_series/spell/cleave.json](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/generated/data/rpg_series/spell/cleave.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/resources/assets/rpg_series/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AREA",
    "area": {
      "vertical_range_multiplier": 0.5
    }
  },
  "deliver": {
    "delay": 2
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {}
      }
    }
  ]
}
```

</details>


#### `rpg_series:fan_of_knives` — ナイフ乱舞 / Fan of Knives

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | ナイフ乱舞 / Fan of Knives |
| スキルID・系統 | `rpg_series:fan_of_knives` / `spell_power:physical_melee` / tier=1 |
| 効果 | 5方向に刃を投射し、追加発射2回。地形反射1回。 |
| ダメージ・回復式 | D[physical_melee](0.8) |
| 射程 | 基準range=15ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準8秒、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 短剣系。`Weapons.java`の既定割り当て。対象MOD外・バニラはfallback設定次第。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rpg_series/spell/fan_of_knives.json](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/generated/data/rpg_series/spell/fan_of_knives.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/resources/assets/rpg_series/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {}
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "direction_offsets": [
        {
          "yaw": -15.0
        },
        {},
        {
          "yaw": 15.0
        },
        {
          "yaw": -30.0
        },
        {
          "yaw": 30.0
        }
      ],
      "launch_properties": {
        "velocity": 1.2,
        "extra_launch_count": 2,
        "extra_launch_delay": 1
      },
      "projectile": {
        "homing_angle": 0.0,
        "travel_sound_interval": 8,
        "perks": {
          "bounce": 1
        }
      }
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.8,
          "knockback": 0.5
        }
      }
    }
  ]
}
```

</details>


#### `rpg_series:flurry` — 乱撃 / Flurry

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 乱撃 / Flurry |
| スキルID・系統 | `rpg_series:flurry` / `spell_power:physical_melee` / tier=1 |
| 効果 | 前方へ勢いを付けながら2種の斬撃を繰り返すチャネル。 |
| ダメージ・回復式 | 近接本体：1×V（通常近接式）。 直適用impactsのチャネル係数 C=1.25÷3=0.416667。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=0ブロック＋entityInteractionRange（通常プレイヤー基準3、装備等で可変） |
| 効果範囲 | target=NONE、近接hitboxで判定。 / 近接形状：[{"height":0.2,"roll":45.0,"arc":120.0},{"height":0.2,"roll":-45.0,"arc":120.0}]（省略値はschema既定） |
| 詠唱 | 1.25秒のチャネル、配信3回。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、進行率比例、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | クレイモア系。`Weapons.java`の既定割り当て。対象MOD外・バニラはfallback設定次第。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`deliver.melee.attacks`のdamage_bonus・hitbox・momentum。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rpg_series/spell/flurry.json](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/generated/data/rpg_series/spell/flurry.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/resources/assets/rpg_series/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "NONE"
  },
  "deliver": {
    "type": "MELEE",
    "melee": {
      "attacks": [
        {
          "attack_speed_multiplier": 2.0,
          "delay": 0.3,
          "forward_momentum": 0.8,
          "hitbox": {
            "height": 0.2,
            "roll": 45.0,
            "arc": 120.0
          }
        },
        {
          "attack_speed_multiplier": 2.0,
          "delay": 0.3,
          "forward_momentum": 0.8,
          "hitbox": {
            "height": 0.2,
            "roll": -45.0,
            "arc": 120.0
          }
        }
      ]
    }
  }
}
```

</details>


#### `rpg_series:ground_slam` — 地砕き / Ground Slam

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 地砕き / Ground Slam |
| スキルID・系統 | `rpg_series:ground_slam` / `spell_power:physical_melee` / tier=1 |
| 効果 | 跳躍演出後に着弾点周辺へ衝撃。地形の破壊はスキルJSONに指定されていない。 |
| ダメージ・回復式 | D[physical_melee](1.5) |
| 射程 | 基準range=0ブロック＋entityInteractionRange（通常プレイヤー基準3、装備等で可変） |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 / 命中点周辺の追加AoE：半径3、減衰=NONE |
| 詠唱 | 1秒＋配信遅延2tick。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、haste適用が既定、共有group=`weapon`、試行時CD 0.5秒。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | ハンマー系。`Weapons.java`の既定割り当て。対象MOD外・バニラはfallback設定次第。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`area_impact.radius`。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rpg_series/spell/ground_slam.json](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/generated/data/rpg_series/spell/ground_slam.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/resources/assets/rpg_series/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "reposition_vertically": -1.5
    }
  },
  "deliver": {
    "delay": 2
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 1.5
        }
      }
    }
  ],
  "area_impact": {
    "radius": 3.0
  }
}
```

</details>


#### `rpg_series:impale` — 串刺し / Impale

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 串刺し / Impale |
| スキルID・系統 | `rpg_series:impale` / `spell_power:physical_melee` / tier=1 |
| 効果 | 武器投射。チャージで威力・飛距離増加、強ノックバック。 |
| ダメージ・回復式 | D[physical_melee](1.2) |
| 射程 | 基準range=16ブロック、満充填で追加+16 |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 1秒で満充填、早放し可（最低充填条件あり）。実時間はhaste等で変動。 |
| クールダウン | 基準10秒、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 槍系。`Weapons.java`の既定割り当て。対象MOD外・バニラはfallback設定次第。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン／タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rpg_series/spell/impale.json](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/generated/data/rpg_series/spell/impale.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/resources/assets/rpg_series/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {}
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "launch_properties": {
        "velocity": 1.5
      },
      "projectile": {
        "homing_angle": 0.0,
        "travel_sound_interval": 8,
        "travel_sound": {
          "id": "spell_engine:weapon_spear_travel"
        }
      }
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 1.2,
          "knockback": 3.0
        }
      }
    }
  ],
  "charge": {
    "output_scaling": 0.6,
    "curve": "EASE_IN_QUART",
    "bonus": {
      "range_add": 16.0
    }
  }
}
```

</details>


#### `rpg_series:smash` — 粉砕 / Smash

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 粉砕 / Smash |
| スキルID・系統 | `rpg_series:smash` / `spell_power:physical_melee` / tier=1 |
| 効果 | 近接打撃に強ノックバックと盾・アイテム使用妨害を付加。 |
| ダメージ・回復式 | 近接本体：1×V（通常近接式）。 追加D[physical_melee](0) |
| 射程 | 基準range=0ブロック＋entityInteractionRange（通常プレイヤー基準3、装備等で可変） |
| 効果範囲 | target=NONE、近接hitboxで判定。 / 近接形状：[{"height":0.2,"roll":15.0,"arc":90.0}]（省略値はschema既定） |
| 詠唱 | 0.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準10秒、haste適用が既定、共有group=`weapon`、試行時CD 1秒。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | メイス系。`Weapons.java`の既定割り当て。対象MOD外・バニラはfallback設定次第。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`deliver.melee.attacks`のdamage_bonus・hitbox・momentum。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rpg_series/spell/smash.json](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/generated/data/rpg_series/spell/smash.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/resources/assets/rpg_series/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "NONE"
  },
  "deliver": {
    "type": "MELEE",
    "melee": {
      "attacks": [
        {
          "attack_speed_multiplier": 1.5,
          "delay": 0.3,
          "hitbox": {
            "height": 0.2,
            "roll": 15.0,
            "arc": 90.0
          }
        }
      ]
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.0,
          "knockback": 3.0
        }
      }
    },
    {
      "action": {
        "type": "DISRUPT",
        "disrupt": {
          "shield_blocking": true,
          "item_usage_seconds": 2.0
        }
      }
    }
  ]
}
```

</details>


#### `rpg_series:swift_strikes` — 疾風連撃 / Swift Strikes

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 疾風連撃 / Swift Strikes |
| スキルID・系統 | `rpg_series:swift_strikes` / `spell_power:physical_melee` / tier=1 |
| 効果 | 短い間隔で2連撃。 |
| ダメージ・回復式 | 近接本体：1×V（通常近接式）。 |
| 射程 | 基準range=0ブロック＋entityInteractionRange（通常プレイヤー基準3、装備等で可変） |
| 効果範囲 | target=NONE、近接hitboxで判定。 / 近接形状：[{"height":0.2,"roll":45.0,"arc":90.0},{"height":0.2,"roll":-45.0,"arc":90.0}]（省略値はschema既定） |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準8秒、haste適用が既定、共有group=`weapon`、試行時CD 1秒。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 剣系。`Weapons.java`の既定割り当て。対象MOD外・バニラはfallback設定次第。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`deliver.melee.attacks`のdamage_bonus・hitbox・momentum。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rpg_series/spell/swift_strikes.json](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/generated/data/rpg_series/spell/swift_strikes.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/resources/assets/rpg_series/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "NONE"
  },
  "deliver": {
    "type": "MELEE",
    "melee": {
      "attacks": [
        {
          "attack_speed_multiplier": 2.0,
          "delay": 0.3,
          "hitbox": {
            "height": 0.2,
            "roll": 45.0,
            "arc": 90.0
          }
        },
        {
          "attack_speed_multiplier": 2.0,
          "delay": 0.3,
          "additional_strike_delay": 0.2,
          "hitbox": {
            "height": 0.2,
            "roll": -45.0,
            "arc": 90.0
          }
        }
      ]
    }
  }
}
```

</details>


#### `rpg_series:swipe` — 掃き払い / Swipe

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 掃き払い / Swipe |
| スキルID・系統 | `rpg_series:swipe` / `spell_power:physical_melee` / tier=1 |
| 効果 | 前方へ滑り込み経路を斬る。同一相手への追加多段は無効。 |
| ダメージ・回復式 | 近接本体：1×V（通常近接式）。 |
| 射程 | 基準range=0ブロック＋entityInteractionRange（通常プレイヤー基準3、装備等で可変） |
| 効果範囲 | target=NONE、近接hitboxで判定。 / 近接形状：[{"length":0.5,"height":0.2,"arc":160.0}]（省略値はschema既定） |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準8秒、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 鎌系。`Weapons.java`の既定割り当て。対象MOD外・バニラはfallback設定次第。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`deliver.melee.attacks`のdamage_bonus・hitbox・momentum。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rpg_series/spell/swipe.json](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/generated/data/rpg_series/spell/swipe.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/resources/assets/rpg_series/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "NONE"
  },
  "deliver": {
    "type": "MELEE",
    "melee": {
      "allow_airborne": false,
      "attacks": [
        {
          "delay": 0.1,
          "additional_strikes": 4,
          "additional_strike_delay": 0.15,
          "additional_hits_on_same_target": false,
          "forward_momentum": 1.75,
          "movement_slipperiness": 0.3,
          "hitbox": {
            "length": 0.5,
            "height": 0.2,
            "arc": 160.0
          }
        }
      ]
    }
  }
}
```

</details>


#### `rpg_series:thrust` — 突き / Thrust

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 突き / Thrust |
| スキルID・系統 | `rpg_series:thrust` / `spell_power:physical_melee` / tier=1 |
| 効果 | 踏み込む刺突。同一相手への追加多段は無効。 |
| ダメージ・回復式 | 近接本体：1×V（通常近接式）。 |
| 射程 | 基準range=0ブロック＋entityInteractionRange（通常プレイヤー基準3、装備等で可変） |
| 効果範囲 | target=NONE、近接hitboxで判定。 / 近接形状：[{"width":0.5,"height":0.2,"arc":160.0}]（省略値はschema既定） |
| 詠唱 | 0.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | グレイブ系。`Weapons.java`の既定割り当て。対象MOD外・バニラはfallback設定次第。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`deliver.melee.attacks`のdamage_bonus・hitbox・momentum。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rpg_series/spell/thrust.json](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/generated/data/rpg_series/spell/thrust.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/resources/assets/rpg_series/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "NONE"
  },
  "deliver": {
    "type": "MELEE",
    "melee": {
      "allow_airborne": false,
      "attacks": [
        {
          "delay": 0.1,
          "additional_strikes": 4,
          "additional_strike_delay": 0.15,
          "additional_hits_on_same_target": false,
          "forward_momentum": 2.25,
          "movement_slipperiness": 0.25,
          "hitbox": {
            "width": 0.5,
            "height": 0.2,
            "arc": 160.0
          }
        }
      ]
    }
  }
}
```

</details>


#### `rpg_series:whirlwind` — 旋風 / Whirlwind

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 旋風 / Whirlwind |
| スキルID・系統 | `rpg_series:whirlwind` / `spell_power:physical_melee` / tier=1 |
| 効果 | 回転しながら周囲を継続攻撃。 |
| ダメージ・回復式 | D[physical_melee](1.2) 直適用impactsのチャネル係数 C=8÷20=0.4。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=0ブロック＋entityInteractionRange（通常プレイヤー基準3、装備等で可変） |
| 効果範囲 | 自分中心：水平R×1、垂直R×0.25、自分除外 |
| 詠唱 | 8秒のチャネル、配信20回。実時間はhaste等で変動。 |
| クールダウン | 基準30秒、進行率比例、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.5（設定・モードによる免除あり）。 |
| 対応武器 | 両刃斧系。`Weapons.java`の既定割り当て。対象MOD外・バニラはfallback設定次第。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rpg_series/spell/whirlwind.json](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/generated/data/rpg_series/spell/whirlwind.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/resources/assets/rpg_series/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AREA",
    "area": {
      "vertical_range_multiplier": 0.25
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 1.2,
          "knockback": 0.8
        }
      }
    }
  ]
}
```

</details>


### 4.2 Wizards（25件）


#### `wizards:arcane_barrage` — 秘術の連射 / Arcane Barrage

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 秘術の連射 / Arcane Barrage |
| スキルID・系統 | `wizards:arcane_barrage` / `spell_power:arcane` / tier=3 |
| 効果 | 秘術の射撃体を3体召喚しArcane Boltを放つ。非攻撃対象・固定砲台、活動12秒。 |
| ダメージ・回復式 | 召喚体へ秘術属性加算1.5+0.25P_arcane、召喚体Arcane BoltはD_arcane(0.7)。属性の基礎登録値を含む最終値・総発射数は未検証。 |
| 射程 | 基準range=16ブロック |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準24秒、haste非適用。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:arcane_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `arcane`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 召喚主の関係・召喚AIの敵味方判定を設定すれば条件付き可。実戦・拠点占有判定は未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`impacts[].action.summon`のspawn_count・寿命・attribute_scaling・actions。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/arcane_barrage.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/arcane_barrage.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "SUMMON",
        "summon": {
          "entity_type_id": "wizards:arcane_emitter",
          "behaviour": {
            "is_attackable": false,
            "dimensions": {
              "height": 0.6
            },
            "movement": {
              "can_move": false,
              "affected_by_gravity": false,
              "is_pushable": false,
              "collision": "NONE"
            },
            "targeting": {
              "revenge": false,
              "look_around": false
            },
            "lifespan": {
              "active_seconds": 12
            },
            "actions": [
              {
                "type": "SPELL_CAST",
                "spell_cast": {
                  "spell_id": "wizards:arcane_bolt",
                  "cooldown": 5,
                  "aiming": {
                    "fallback": "FORWARD"
                  }
                }
              }
            ]
          },
          "attribute_scaling": {
            "entries": [
              {
                "attribute_id": "minecraft:attack_damage",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:arcane",
                    "operation": "ADD_VALUE",
                    "base": 0.0,
                    "coefficient": 0.5
                  }
                ]
              },
              {
                "attribute_id": "spell_power:arcane",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:arcane",
                    "operation": "ADD_VALUE",
                    "base": 1.5,
                    "coefficient": 0.25
                  }
                ]
              },
              {
                "attribute_id": "minecraft:attack_knockback",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:arcane",
                    "operation": "ADD_VALUE",
                    "base": 0.0,
                    "coefficient": 0.1
                  }
                ]
              }
            ]
          },
          "placements": [
            {
              "force_onto_ground": false,
              "apply_yaw": true,
              "apply_pitch": true,
              "location_offset_y": 1.0
            },
            {
              "delay_ticks": 10,
              "force_onto_ground": false,
              "location_offset_by_look": 2.0,
              "location_yaw_offset": 90.0,
              "apply_yaw": true,
              "apply_pitch": true,
              "location_offset_y": 1.0
            },
            {
              "delay_ticks": 20,
              "force_onto_ground": false,
              "location_offset_by_look": 2.0,
              "location_yaw_offset": -90.0,
              "apply_yaw": true,
              "apply_pitch": true,
              "location_offset_y": 1.0
            },
            {
              "delay_ticks": 30,
              "force_onto_ground": false,
              "location_offset_by_look": 4.0,
              "location_yaw_offset": 90.0,
              "apply_yaw": true,
              "apply_pitch": true,
              "location_offset_y": 1.0
            },
            {
              "delay_ticks": 40,
              "force_onto_ground": false,
              "location_offset_by_look": 4.0,
              "location_yaw_offset": -90.0,
              "apply_yaw": true,
              "apply_pitch": true,
              "location_offset_y": 1.0
            },
            {
              "delay_ticks": 50,
              "force_onto_ground": false,
              "location_offset_by_look": 6.0,
              "location_yaw_offset": 90.0,
              "apply_yaw": true,
              "apply_pitch": true,
              "location_offset_y": 1.0
            },
            {
              "delay_ticks": 60,
              "force_onto_ground": false,
              "location_offset_by_look": 6.0,
              "location_yaw_offset": -90.0,
              "apply_yaw": true,
              "apply_pitch": true,
              "location_offset_y": 1.0
            }
          ],
          "spawn_count": 3,
          "group_placements": [
            {
              "force_onto_ground": false,
              "location_offset_by_look": 2.0,
              "location_yaw_offset": 180.0
            }
          ]
        }
      }
    }
  ]
}
```

</details>


#### `wizards:arcane_beam` — 秘術のビーム / Arcane Beam

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 秘術のビーム / Arcane Beam |
| スキルID・系統 | `wizards:arcane_beam` / `spell_power:arcane` / tier=3 |
| 効果 | 直線ビームのチャネル。終了時にArcane Chargeを全消費。 |
| ダメージ・回復式 | D[arcane](1) 直適用impactsのチャネル係数 C=5÷25=0.2。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=32ブロック |
| 効果範囲 | 視線上のBEAM。描画widthは当たり判定半径ではない。壁・交差対象処理はBeam/TargetHelper。 |
| 詠唱 | 5秒のチャネル、配信25回。実時間はhaste等で変動。 |
| クールダウン | 基準10秒、進行率比例、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:arcane_stone`×1（成功時に消費）。耐久1、exhaust 0.3（設定・モードによる免除あり）。 終了時に状態`wizards:arcane_charge`を消費。 |
| 対応武器 | 対応書タグ `arcane`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/arcane_beam.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/arcane_beam.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "BEAM",
    "beam": {
      "color_rgba": 4284940287,
      "width": 0.08,
      "flow": 1.5,
      "block_hit": {}
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {}
      }
    }
  ]
}
```

</details>


#### `wizards:arcane_blast` — 秘術の炸裂 / Arcane Blast

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 秘術の炸裂 / Arcane Blast |
| スキルID・系統 | `wizards:arcane_blast` / `spell_power:arcane` / tier=1 |
| 効果 | 対象を直接攻撃し、自分にArcane Chargeを付与・加算。最大amplifier=2、3段階。秘術属性の基礎値に1段階あたり+15%。 |
| ダメージ・回復式 | D[arcane](0.8) |
| 射程 | 基準range=16ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 1.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準0秒（duration省略の既定0）、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:arcane_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 上位秘術杖／wizard staff選択肢。武器Java登録とweaponタグを照合。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/arcane_blast.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/arcane_blast.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "sticky": true
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.8,
          "knockback": 0.5
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "apply_to_caster": true,
        "status_effect": {
          "effect_id": "wizards:arcane_charge",
          "amplifier": 1,
          "amplifier_cap": 2,
          "apply_mode": "ADD"
        }
      }
    }
  ]
}
```

</details>


#### `wizards:arcane_blink` — 瞬間移動 / Blink

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 瞬間移動 / Blink |
| スキルID・系統 | `wizards:arcane_blink` / `spell_power:arcane` / tier=4 |
| 効果 | 前方15ブロックへ転移。minimum_distance=3、障害物・安全地点の条件で失敗する可能性がある。 |
| ダメージ・回復式 | 直接ダメージ・回復なし（状態付与／移動）。効果の強度は下記パラメータと効果Java登録に依存。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:arcane_stone`×1（成功時に消費）。耐久1、exhaust 0.4（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `arcane`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ／アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/arcane_blink.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/arcane_blink.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "TELEPORT",
        "teleport": {
          "mode": "FORWARD",
          "minimum_distance": 3.0,
          "fizzle": {},
          "forward": {
            "distance": 15.0
          }
        }
      }
    }
  ]
}
```

</details>


#### `wizards:arcane_bolt` — 秘術の矢 / Arcane Bolt

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 秘術の矢 / Arcane Bolt |
| スキルID・系統 | `wizards:arcane_bolt` / `spell_power:arcane` / tier=0 |
| 効果 | 単体向け秘術投射。 |
| ダメージ・回復式 | D[arcane](0.7) |
| 射程 | 基準range=48ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 1秒。実時間はhaste等で変動。 |
| クールダウン | 基準0秒（duration省略の既定0）、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:arcane_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 秘術ワンド／低位秘術杖。武器Java登録とweaponタグを照合。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/arcane_bolt.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/arcane_bolt.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {}
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "projectile": {}
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.7,
          "knockback": 0.6
        }
      }
    }
  ]
}
```

</details>


#### `wizards:arcane_evocation` — 秘術の奔流 / Evocation

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 秘術の奔流 / Evocation |
| スキルID・系統 | `wizards:arcane_evocation` / `spell_power:arcane` / tier=4 |
| 効果 | 自己強化をチャネルで蓄積。各段階でcrit chance・hasteの基礎値+3%、被ダメージ基礎倍率+10%。amplifier上限9。 |
| ダメージ・回復式 | 直接ダメージ・回復なし（状態付与／移動）。効果の強度は下記パラメータと効果Java登録に依存。 直適用impactsのチャネル係数 C=5÷10=0.5。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 5秒のチャネル、配信10回。実時間はhaste等で変動。 |
| クールダウン | 基準45秒、進行率比例、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:arcane_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `arcane`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/arcane_evocation.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/arcane_evocation.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "wizards:arcane_evocation",
          "amplifier": 1,
          "amplifier_cap": 9,
          "apply_mode": "ADD"
        }
      }
    }
  ]
}
```

</details>


#### `wizards:arcane_explosion` — 秘術の爆発 / Arcane Explosion

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 秘術の爆発 / Arcane Explosion |
| スキルID・系統 | `wizards:arcane_explosion` / `spell_power:arcane` / tier=2 |
| 効果 | 自分を中心とした秘術の範囲攻撃。 |
| ダメージ・回復式 | D[arcane](0.9) |
| 射程 | 基準range=6ブロック |
| 効果範囲 | 自分中心：水平R×1、垂直R×0.5、自分除外 |
| 詠唱 | 1.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準10秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:arcane_stone`×1（成功時に消費）。耐久1、exhaust 0.2（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `arcane`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/arcane_explosion.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/arcane_explosion.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AREA",
    "area": {
      "vertical_range_multiplier": 0.5
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.9,
          "knockback": 0.8
        }
      }
    }
  ]
}
```

</details>


#### `wizards:arcane_missile` — 秘術の弾 / Arcane Missiles

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 秘術の弾 / Arcane Missiles |
| スキルID・系統 | `wizards:arcane_missile` / `spell_power:arcane` / tier=2 |
| 効果 | 追尾弾を継続発射。対象捕捉時は3方向、反射1・貫通2。単発係数をそのまま総威力と解釈しないこと。 |
| ダメージ・回復式 | D[arcane](0.8) 直適用impactsのチャネル係数 C=4÷12=0.333333。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=64ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 4秒のチャネル、配信12回。実時間はhaste等で変動。 |
| クールダウン | 基準2秒、進行率比例、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:arcane_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `arcane`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/arcane_missile.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/arcane_missile.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "sticky": true
    }
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "direction_offsets": [
        {
          "yaw": 15.0
        },
        {
          "pitch": -15.0
        },
        {
          "yaw": -15.0
        }
      ],
      "direction_offsets_require_target": true,
      "launch_properties": {
        "velocity": 1.25
      },
      "projectile": {
        "homing_angle": 4.0,
        "homing_angles": [
          60.0,
          30.0,
          15.0
        ],
        "homing_after_absolute_distance": 8.0,
        "homing_after_relative_distance": 0.3,
        "perks": {
          "bounce": 1,
          "pierce": 2
        }
      }
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.8,
          "knockback": 0.5
        }
      }
    }
  ]
}
```

</details>


#### `wizards:fire_blast` — 業火弾 / Pyroblast

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 業火弾 / Pyroblast |
| スキルID・系統 | `wizards:fire_blast` / `spell_power:fire` / tier=1 |
| 効果 | 着弾時に範囲爆発する火球。外周でダメージ減衰。 |
| ダメージ・回復式 | D[fire](1) |
| 射程 | 基準range=64ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 / 命中点周辺の追加AoE：半径2.5、減衰=SQUARED |
| 詠唱 | 1.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準0秒（duration省略の既定0）、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:fire_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 上位炎杖／wizard staff選択肢。武器Java登録とweaponタグを照合。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`area_impact.radius`。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/fire_blast.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/fire_blast.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {}
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "launch_properties": {
        "velocity": 1.25
      },
      "projectile": {}
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "knockback": 1.1
        }
      }
    }
  ],
  "area_impact": {
    "radius": 2.5,
    "area": {
      "distance_dropoff": "SQUARED"
    }
  }
}
```

</details>


#### `wizards:fire_breath` — 炎のブレス / Fire Breath

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 炎のブレス / Fire Breath |
| スキルID・系統 | `wizards:fire_breath` / `spell_power:fire` / tier=2 |
| 効果 | 前方40度の範囲を継続攻撃し炎上。 |
| ダメージ・回復式 | D[fire](0.9) 直適用impactsのチャネル係数 C=5÷25=0.2。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=10ブロック |
| 効果範囲 | 自分中心：水平R×1、垂直R×1、前方角40度、自分除外 |
| 詠唱 | 5秒のチャネル、配信25回。実時間はhaste等で変動。 |
| クールダウン | 基準10秒、進行率比例、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:fire_stone`×1（成功時に消費）。耐久1、exhaust 0.2（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `fire`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/fire_breath.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/fire_breath.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AREA",
    "area": {
      "distance_dropoff": "SQUARED",
      "angle_degrees": 40.0
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.9,
          "knockback": 0.9
        }
      }
    },
    {
      "action": {
        "type": "FIRE",
        "fire": {}
      }
    }
  ]
}
```

</details>


#### `wizards:fire_hydra` — 炎のヒドラ / Fire Hydra

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 炎のヒドラ / Fire Hydra |
| スキルID・系統 | `wizards:fire_hydra` / `spell_power:fire` / tier=4 |
| 効果 | 火球を撃つ固定のヒドラ頭部3体を召喚。非攻撃対象、活動30秒。 |
| ダメージ・回復式 | 召喚体へ炎属性加算1.5+0.35P_fire、召喚体FireballはD_fire(0.8)+炎上。最終属性と総攻撃回数は未検証。 |
| 射程 | 基準range=16ブロック |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準30秒、haste非適用。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:fire_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `fire`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 召喚主の関係・召喚AIの敵味方判定を設定すれば条件付き可。実戦・拠点占有判定は未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`impacts[].action.summon`のspawn_count・寿命・attribute_scaling・actions。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/fire_hydra.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/fire_hydra.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "SUMMON",
        "summon": {
          "entity_type_id": "wizards:fire_hydra",
          "behaviour": {
            "is_attackable": false,
            "movement": {
              "can_move": false,
              "affected_by_gravity": false,
              "is_pushable": false,
              "collision": "NONE"
            },
            "targeting": {
              "automatic_targeting": "HOSTILE",
              "detection_range": {
                "mode": "MAXIMUM_ACTION_RANGE"
              }
            },
            "lifespan": {
              "spawn_ticks": 20,
              "active_seconds": 30,
              "despawn_ticks": 20
            },
            "actions": [
              {
                "type": "SPELL_CAST",
                "spell_cast": {
                  "spell_id": "wizards:fireball"
                }
              }
            ]
          },
          "attribute_scaling": {
            "entries": [
              {
                "attribute_id": "minecraft:max_health",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:fire",
                    "operation": "ADD_VALUE",
                    "base": 0.0,
                    "coefficient": 2.0
                  }
                ]
              },
              {
                "attribute_id": "minecraft:armor",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:fire",
                    "operation": "ADD_VALUE",
                    "base": 10.0,
                    "coefficient": 0.1
                  }
                ]
              },
              {
                "attribute_id": "minecraft:attack_damage",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:fire",
                    "operation": "ADD_VALUE",
                    "base": 0.0,
                    "coefficient": 0.5
                  }
                ]
              },
              {
                "attribute_id": "spell_power:fire",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:fire",
                    "operation": "ADD_VALUE",
                    "base": 1.5,
                    "coefficient": 0.35
                  }
                ]
              },
              {
                "attribute_id": "minecraft:attack_knockback",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:fire",
                    "operation": "ADD_VALUE",
                    "base": 0.0,
                    "coefficient": 0.1
                  }
                ]
              },
              {
                "attribute_id": "minecraft:knockback_resistance",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:fire",
                    "operation": "ADD_VALUE",
                    "base": 5.0,
                    "coefficient": 0.05
                  }
                ]
              }
            ]
          },
          "placements": [
            {
              "location_offset_by_look": 1.0,
              "apply_yaw": true
            },
            {
              "delay_ticks": 5,
              "location_offset_by_look": 1.0,
              "location_yaw_offset": 90.0,
              "apply_yaw": true
            },
            {
              "delay_ticks": 10,
              "location_offset_by_look": 1.0,
              "location_yaw_offset": 270.0,
              "apply_yaw": true
            },
            {
              "delay_ticks": 15,
              "location_offset_by_look": 1.0,
              "location_yaw_offset": 180.0,
              "apply_yaw": true
            }
          ],
          "spawn_count": 3,
          "group_placements": [
            {
              "location_offset_by_look": 3.0,
              "location_yaw_offset": 90.0,
              "apply_yaw": true
            },
            {
              "delay_ticks": 20,
              "location_offset_by_look": 3.0,
              "location_yaw_offset": 270.0,
              "apply_yaw": true
            },
            {
              "delay_ticks": 40,
              "location_offset_by_look": 3.0,
              "apply_yaw": true
            },
            {
              "delay_ticks": 60,
              "location_offset_by_look": 3.0,
              "location_yaw_offset": 180.0,
              "apply_yaw": true
            }
          ]
        }
      }
    }
  ]
}
```

</details>


#### `wizards:fire_meteor` — メテオ / Meteor

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | メテオ / Meteor |
| スキルID・系統 | `wizards:fire_meteor` / `spell_power:fire` / tier=3 |
| 効果 | 対象周辺へ隕石を基本1+追加2発落とす。 |
| ダメージ・回復式 | D[fire](1) |
| 射程 | 基準range=32ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 / 命中点周辺の追加AoE：半径6、減衰=SQUARED |
| 詠唱 | 1秒。実時間はhaste等で変動。 |
| クールダウン | 基準10秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:fire_stone`×1（成功時に消費）。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `fire`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`area_impact.radius`。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/fire_meteor.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/fire_meteor.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "sticky": true
    }
  },
  "deliver": {
    "type": "METEOR",
    "meteor": {
      "launch_radius": 4.0,
      "launch_properties": {
        "velocity": 0.8,
        "extra_launch_count": 2,
        "extra_launch_delay": 5
      },
      "projectile": {}
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "knockback": 2.0
        }
      }
    }
  ],
  "area_impact": {
    "radius": 6.0,
    "area": {
      "distance_dropoff": "SQUARED"
    }
  }
}
```

</details>


#### `wizards:fire_scorch` — スコーチ / Scorch

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | スコーチ / Scorch |
| スキルID・系統 | `wizards:fire_scorch` / `spell_power:fire` / tier=0 |
| 効果 | 捕捉した対象を直接焼き、3秒炎上。 |
| ダメージ・回復式 | D[fire](0.6) |
| 射程 | 基準range=16ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 1.2秒。実時間はhaste等で変動。 |
| クールダウン | 基準0秒（duration省略の既定0）、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:fire_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 初心者ワンド。武器Java登録とweaponタグを照合。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/fire_scorch.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/fire_scorch.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "required": true,
      "sticky": true
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.6,
          "knockback": 0.6
        }
      }
    },
    {
      "action": {
        "type": "FIRE",
        "fire": {
          "duration": 3.0
        }
      }
    }
  ]
}
```

</details>


#### `wizards:fire_slash` — 火炎の斬撃 / Flame Slash

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 火炎の斬撃 / Flame Slash |
| スキルID・系統 | `wizards:fire_slash` / `spell_power:fire` / tier=2 |
| 効果 | 幅広い貫通する炎の波。チャージで出力・投射体サイズ増加、3秒炎上。 |
| ダメージ・回復式 | D[fire](0.75) |
| 射程 | 基準range=16ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 1秒で満充填、早放し可（最低充填条件あり）。実時間はhaste等で変動。 |
| クールダウン | 基準8秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:fire_stone`×1（成功時に消費）。耐久1、exhaust 0.2（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `fire`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/fire_slash.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/fire_slash.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {}
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "launch_properties": {
        "velocity": 0.5
      },
      "projectile": {
        "travel_sound_interval": 15,
        "travel_sound": {
          "id": "wizards:fire_slash_travel"
        },
        "perks": {
          "pierce": 9999
        },
        "hitbox": {
          "width": 3.0,
          "height": 0.25,
          "length": 1.0
        }
      }
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.75,
          "knockback": 0.5
        }
      }
    },
    {
      "action": {
        "type": "FIRE",
        "fire": {
          "duration": 3.0
        }
      }
    }
  ],
  "charge": {
    "output_scaling": 0.5,
    "bonus": {
      "projectile_scale_multiply": 1.0
    }
  }
}
```

</details>


#### `wizards:fire_storm` — 業火の嵐 / Firestorm

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 業火の嵐 / Firestorm |
| スキルID・系統 | `wizards:fire_storm` / `spell_power:fire` / tier=3 |
| 効果 | 自分の周囲を継続攻撃し炎上。 |
| ダメージ・回復式 | D[fire](0.8) 直適用impactsのチャネル係数 C=5÷8=0.625。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=4ブロック |
| 効果範囲 | 自分中心：水平R×1、垂直R×0.5、自分除外 |
| 詠唱 | 5秒のチャネル、配信8回。実時間はhaste等で変動。 |
| クールダウン | 基準20秒、進行率比例、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:fire_stone`×1（成功時に消費）。耐久1、exhaust 0.4（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `fire`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/fire_storm.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/fire_storm.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AREA",
    "area": {
      "vertical_range_multiplier": 0.5
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.8,
          "knockback": 0.5
        }
      }
    },
    {
      "action": {
        "type": "FIRE",
        "fire": {}
      }
    }
  ]
}
```

</details>


#### `wizards:fire_wall` — 炎の壁 / Wall of Flames

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 炎の壁 / Wall of Flames |
| スキルID・系統 | `wizards:fire_wall` / `spell_power:fire` / tier=4 |
| 効果 | 複数のクラウドを横並びに配置して8秒間の炎の壁を作る。8tickごとに攻撃・炎上。 |
| ダメージ・回復式 | D[fire](0.8) |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 / クラウド：半径0.9、垂直倍率4、持続8.0秒、8tick間隔 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準24秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:fire_stone`×1（成功時に消費）。耐久1、exhaust 0.4（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `fire`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ／タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`deliver.clouds`の半径・寿命・間隔。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/fire_wall.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/fire_wall.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "deliver": {
    "type": "CLOUD",
    "clouds": [
      {
        "volume": {
          "radius": 0.9,
          "area": {
            "vertical_range_multiplier": 4.0
          }
        },
        "time_to_live_seconds": 8.0,
        "impact_tick_interval": 8,
        "placement": {
          "location_offset_by_look": 4.472136,
          "location_yaw_offset": -63.434948,
          "apply_yaw": true
        },
        "additional_placements": [
          {
            "delay_ticks": 4,
            "location_offset_by_look": 2.828427,
            "location_yaw_offset": -45.0,
            "apply_yaw": true
          },
          {
            "delay_ticks": 4,
            "location_offset_by_look": 2.0,
            "apply_yaw": true
          },
          {
            "delay_ticks": 4,
            "location_offset_by_look": 2.828427,
            "location_yaw_offset": 45.0,
            "apply_yaw": true
          },
          {
            "delay_ticks": 4,
            "location_offset_by_look": 4.472136,
            "location_yaw_offset": 63.434948,
            "apply_yaw": true
          }
        ],
        "spawn": {}
      }
    ]
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.8,
          "knockback": 0.4
        }
      }
    },
    {
      "action": {
        "type": "FIRE",
        "fire": {}
      }
    }
  ]
}
```

</details>


#### `wizards:fireball` — ファイアボール / Fireball

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | ファイアボール / Fireball |
| スキルID・系統 | `wizards:fireball` / `spell_power:fire` / tier=0 |
| 効果 | 火球投射と4秒炎上。名称に反して、この定義にarea_impactはない。 |
| ダメージ・回復式 | D[fire](0.8) |
| 射程 | 基準range=64ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 1.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準0秒（duration省略の既定0）、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:fire_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 炎ワンド／低位炎杖。武器Java登録とweaponタグを照合。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/fireball.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/fireball.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {}
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "launch_properties": {},
      "projectile": {}
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.8,
          "knockback": 0.8
        }
      }
    },
    {
      "action": {
        "type": "FIRE",
        "fire": {
          "duration": 4.0
        }
      }
    }
  ]
}
```

</details>


#### `wizards:frost_blizzard` — ブリザード / Blizzard

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | ブリザード / Blizzard |
| スキルID・系統 | `wizards:frost_blizzard` / `spell_power:frost` / tier=4 |
| 効果 | 対象付近へ氷片を連続落下。各発射で基本1+追加3発、爆風減衰と鈍足を伴う。 |
| ダメージ・回復式 | D[frost](0.7) 直適用impactsのチャネル係数 C=8÷12=0.666667。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=32ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 / 命中点周辺の追加AoE：半径3、減衰=SQUARED |
| 詠唱 | 8秒のチャネル、配信12回。実時間はhaste等で変動。 |
| クールダウン | 基準16秒、進行率比例、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:frost_stone`×1（成功時に消費）。耐久1、exhaust 0.4（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `frost`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`area_impact.radius`。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/frost_blizzard.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/frost_blizzard.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "sticky": true
    }
  },
  "deliver": {
    "type": "METEOR",
    "meteor": {
      "launch_radius": 3.0,
      "launch_properties": {
        "extra_launch_count": 3,
        "extra_launch_delay": 4
      },
      "projectile": {
        "divergence": 8.0
      }
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.7,
          "knockback": 0.2
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "wizards:frost_slowness",
          "duration": 3.0,
          "amplifier_cap": 1,
          "apply_mode": "ADD",
          "apply_limit": {
            "health_base": 80.0,
            "spell_power_multiplier": 4.0
          }
        }
      }
    }
  ],
  "area_impact": {
    "radius": 3.0,
    "area": {
      "distance_dropoff": "SQUARED"
    }
  }
}
```

</details>


#### `wizards:frost_elemental` — 氷の精霊 / Frost Elemental

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 氷の精霊 / Frost Elemental |
| スキルID・系統 | `wizards:frost_elemental` / `spell_power:frost` / tier=4 |
| 効果 | 氷の精霊を1体召喚、活動30秒。Frost Shard、近接、近距離Frost Novaを使用。 |
| ダメージ・回復式 | 召喚体へ氷属性加算1.5+0.45P_frost、近接属性加算0.5P_frost、最大HP加算P_frost。使用スキルごとの式を参照。 |
| 射程 | 基準range=16ブロック |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準30秒、haste非適用。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:frost_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `frost`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 召喚主の関係・召喚AIの敵味方判定を設定すれば条件付き可。実戦・拠点占有判定は未検証。 |
| ロール分類（設計上の提案） | メイジ／タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`impacts[].action.summon`のspawn_count・寿命・attribute_scaling・actions。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/frost_elemental.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/frost_elemental.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "SUMMON",
        "summon": {
          "entity_type_id": "wizards:frost_elemental",
          "behaviour": {
            "movement": {
              "follow": {
                "teleport_after_distance": 32.0
              }
            },
            "targeting": {
              "automatic_targeting": "HOSTILE"
            },
            "lifespan": {
              "spawn_ticks": 20,
              "active_seconds": 30,
              "despawn_ticks": 20
            },
            "actions": [
              {
                "type": "SPELL_CAST",
                "spell_cast": {
                  "spell_id": "wizards:frost_shard"
                }
              },
              {
                "type": "SPELL_CAST",
                "spell_cast": {
                  "spell_id": "wizards:frost_nova",
                  "cooldown": 60,
                  "range": {
                    "max": 1.5
                  },
                  "release_animation_variants": [
                    2
                  ]
                }
              },
              {
                "type": "MELEE_ATTACK",
                "melee_attack": {
                  "speed": 2.0,
                  "windup": 0.4,
                  "radius": 1.0,
                  "animation_variants": [
                    1,
                    2
                  ]
                }
              }
            ]
          },
          "attribute_scaling": {
            "entries": [
              {
                "attribute_id": "minecraft:max_health",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:frost",
                    "operation": "ADD_VALUE",
                    "base": 0.0,
                    "coefficient": 1.0
                  }
                ]
              },
              {
                "attribute_id": "minecraft:armor",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:frost",
                    "operation": "ADD_VALUE",
                    "base": 5.0,
                    "coefficient": 0.05
                  }
                ]
              },
              {
                "attribute_id": "minecraft:attack_damage",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:frost",
                    "operation": "ADD_VALUE",
                    "base": 0.0,
                    "coefficient": 0.5
                  }
                ]
              },
              {
                "attribute_id": "spell_power:frost",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:frost",
                    "operation": "ADD_VALUE",
                    "base": 1.5,
                    "coefficient": 0.45
                  }
                ]
              },
              {
                "attribute_id": "minecraft:attack_knockback",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:frost",
                    "operation": "ADD_VALUE",
                    "base": 0.0,
                    "coefficient": 0.1
                  }
                ]
              },
              {
                "attribute_id": "minecraft:knockback_resistance",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:frost",
                    "operation": "ADD_VALUE",
                    "base": 2.5,
                    "coefficient": 0.025
                  }
                ]
              }
            ]
          },
          "placements": [
            {
              "location_offset_by_look": 2.0,
              "location_yaw_offset": 90.0,
              "apply_yaw": true
            },
            {
              "location_offset_by_look": 2.0,
              "location_yaw_offset": 270.0,
              "apply_yaw": true
            },
            {
              "location_offset_by_look": 2.0,
              "apply_yaw": true
            },
            {
              "location_offset_by_look": 2.0,
              "location_yaw_offset": 180.0,
              "apply_yaw": true
            }
          ]
        }
      }
    }
  ]
}
```

</details>


#### `wizards:frost_lance` — 氷の槍 / Ice Lance

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 氷の槍 / Ice Lance |
| スキルID・系統 | `wizards:frost_lance` / `spell_power:frost` / tier=3 |
| 効果 | チャージで射程・出力等が増す貫通氷槍。5秒鈍足。 |
| ダメージ・回復式 | D[frost](1) |
| 射程 | 基準range=16ブロック、満充填で追加+16 |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 1.5秒で満充填、早放し可（最低充填条件あり）。実時間はhaste等で変動。 |
| クールダウン | 基準8秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:frost_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `frost`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/frost_lance.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/frost_lance.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {}
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "launch_properties": {
        "velocity": 1.2
      },
      "projectile": {
        "homing_angle": 2.0,
        "travel_sound": {
          "id": "spell_engine:weapon_spear_travel"
        },
        "perks": {
          "pierce": 999
        }
      }
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "knockback": 1.5
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "wizards:frost_slowness",
          "duration": 5.0,
          "amplifier_cap": 1,
          "apply_mode": "ADD",
          "apply_limit": {
            "health_base": 100.0,
            "spell_power_multiplier": 4.0
          }
        }
      }
    }
  ],
  "charge": {
    "output_scaling": 0.6,
    "curve": "EASE_IN_QUART",
    "bonus": {
      "range_add": 16.0,
      "projectile_launch": {
        "velocity": 0.8
      },
      "projectile_scale_multiply": 1.0
    }
  }
}
```

</details>


#### `wizards:frost_nova` — フロストノヴァ / Frost Nova

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | フロストノヴァ / Frost Nova |
| スキルID・系統 | `wizards:frost_nova` / `spell_power:frost` / tier=2 |
| 効果 | 周囲を凍結して移動を妨害し氷ダメージ。凍結は直接被弾で解除され、氷攻撃のcrit chance脆弱性+1。 |
| ダメージ・回復式 | D[frost](0.2) |
| 射程 | 基準range=6ブロック |
| 効果範囲 | 自分中心：水平R×1、垂直R×0.5、自分除外 |
| 詠唱 | 0.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準10秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:frost_stone`×1（成功時に消費）。耐久1、exhaust 0.2（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `frost`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク／メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/frost_nova.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/frost_nova.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AREA",
    "area": {
      "vertical_range_multiplier": 0.5
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.2,
          "knockback": 0.8
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "wizards:frozen",
          "duration": 6.0,
          "amplifier": 1,
          "amplifier_cap": 9,
          "apply_mode": "ADD",
          "apply_limit": {
            "health_base": 60.0,
            "spell_power_multiplier": 4.0
          }
        }
      }
    }
  ]
}
```

</details>


#### `wizards:frost_shard` — 氷の欠片 / Frost Shard

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 氷の欠片 / Frost Shard |
| スキルID・系統 | `wizards:frost_shard` / `spell_power:frost` / tier=0 |
| 効果 | 地形反射2回の氷片。 |
| ダメージ・回復式 | D[frost](0.6) |
| 射程 | 基準range=48ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 1秒。実時間はhaste等で変動。 |
| クールダウン | 基準0秒（duration省略の既定0）、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:frost_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 氷ワンド／低位氷杖。武器Java登録とweaponタグを照合。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/frost_shard.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/frost_shard.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {}
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "launch_properties": {
        "velocity": 1.2
      },
      "projectile": {
        "perks": {
          "bounce": 2
        }
      }
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.6
        }
      }
    }
  ]
}
```

</details>


#### `wizards:frost_shield` — 氷の盾 / Frost Shield

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 氷の盾 / Frost Shield |
| スキルID・系統 | `wizards:frost_shield` / `spell_power:frost` / tier=3 |
| 効果 | 8秒間の自己防御。移動速度基礎値-50%。mixinはBYPASSES_INVULNERABILITYを除く受ける攻撃量をブロックし、IS_FIREの被害無効と消火を行う。例外タグや他MODとの相互作用は未検証。 |
| ダメージ・回復式 | 直接ダメージ・回復なし（状態付与／移動）。効果の強度は下記パラメータと効果Java登録に依存。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準30秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:frost_stone`×1（成功時に消費）。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `frost`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク／メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/frost_shield.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/frost_shield.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "wizards:frost_shield",
          "duration": 8.0
        }
      }
    }
  ]
}
```

</details>


#### `wizards:frost_spikes` — 氷の棘 / Frost Spikes

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 氷の棘 / Frost Spikes |
| スキルID・系統 | `wizards:frost_spikes` / `spell_power:frost` / tier=2 |
| 効果 | 前方に5つの氷棘領域を順次設置し、凍結とダメージ。 |
| ダメージ・回復式 | D[frost](0.5) |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 / クラウド：半径0.9、垂直倍率2、持続0.45秒、間隔5tick（既定） |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準8秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:frost_stone`×1（成功時に消費）。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `frost`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク／メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`deliver.clouds`の半径・寿命・間隔。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/frost_spikes.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/frost_spikes.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "deliver": {
    "type": "CLOUD",
    "clouds": [
      {
        "volume": {
          "radius": 0.9,
          "area": {
            "vertical_range_multiplier": 2.0
          }
        },
        "time_to_live_seconds": 0.45,
        "placement_delay_stacks": false,
        "placement": {
          "location_offset_by_look": 1.5,
          "apply_yaw": true
        },
        "additional_placements": [
          {
            "delay_ticks": 2,
            "location_offset_by_look": 3.0,
            "apply_yaw": true
          },
          {
            "delay_ticks": 4,
            "location_offset_by_look": 4.5,
            "apply_yaw": true
          },
          {
            "delay_ticks": 6,
            "location_offset_by_look": 6.0,
            "apply_yaw": true
          },
          {
            "delay_ticks": 8,
            "location_offset_by_look": 7.5,
            "apply_yaw": true
          }
        ],
        "spawn": {}
      }
    ]
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.5,
          "knockback": 0.0
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "wizards:frozen",
          "duration": 6.0,
          "amplifier": 1,
          "amplifier_cap": 9,
          "apply_mode": "ADD",
          "apply_limit": {
            "health_base": 60.0,
            "spell_power_multiplier": 4.0
          }
        }
      }
    }
  ]
}
```

</details>


#### `wizards:frostbolt` — 氷の矢 / Frostbolt

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 氷の矢 / Frostbolt |
| スキルID・系統 | `wizards:frostbolt` / `spell_power:frost` / tier=1 |
| 効果 | 鈍足を与える氷弾。追加対象へのricochet=2、地形bounce=2。 |
| ダメージ・回復式 | D[frost](0.8) |
| 射程 | 基準range=64ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 1.1秒。実時間はhaste等で変動。 |
| クールダウン | 基準0秒（duration省略の既定0）、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:frost_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 上位氷杖／wizard staff選択肢。武器Java登録とweaponタグを照合。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | メイジ |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/wizards/spell/frostbolt.json](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/generated/data/wizards/spell/frostbolt.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/resources/assets/wizards/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {}
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "launch_properties": {
        "velocity": 1.2
      },
      "projectile": {
        "homing_angle": 2.0,
        "perks": {
          "ricochet": 2,
          "bounce": 2
        }
      }
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.8
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "wizards:frost_slowness",
          "duration": 5.0,
          "amplifier_cap": 1,
          "apply_mode": "ADD",
          "apply_limit": {
            "health_base": 100.0,
            "spell_power_multiplier": 4.0
          }
        }
      }
    }
  ]
}
```

</details>


### 4.3 Rogues（12件）


#### `rogues:bear_trap` — 熊罠 / Bear Trap

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 熊罠 / Bear Trap |
| スキルID・系統 | `rogues:bear_trap` / `spell_power:physical_melee_dual` / tier=3 |
| 効果 | 周囲に熊罠を3つ設置、20秒持続。各罠は敵1体に発動後、ダメージと3秒の移動・ジャンプ拘束。攻撃・詠唱は拘束だけでは禁止しない。 |
| ダメージ・回復式 | D[physical_melee_dual](1) |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 / クラウド：半径0.6、垂直倍率0.5、持続20.0秒、2tick間隔 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準15秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `rogue`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク／アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`deliver.clouds`の半径・寿命・間隔。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/bear_trap.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/bear_trap.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "deliver": {
    "type": "CLOUD",
    "clouds": [
      {
        "entity_type_id": "rogues:bear_trap",
        "spawn_ticks": 20,
        "despawn_ticks": 15,
        "volume": {
          "radius": 0.6,
          "area": {
            "vertical_range_multiplier": 0.5
          }
        },
        "time_to_live_seconds": 20.0,
        "impact_tick_interval": 2,
        "impact_cap": 1,
        "placement": {
          "location_offset_by_look": 2.0,
          "apply_yaw": true
        },
        "additional_placements": [
          {
            "delay_ticks": 3,
            "location_offset_by_look": 2.0,
            "location_yaw_offset": 120.0,
            "apply_yaw": true
          },
          {
            "delay_ticks": 6,
            "location_offset_by_look": 2.0,
            "location_yaw_offset": 240.0,
            "apply_yaw": true
          }
        ],
        "spawn": {},
        "despawn": {}
      }
    ]
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "knockback": 0.0
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "rogues:bear_trap",
          "duration": 3.0,
          "apply_limit": {
            "health_base": 100.0,
            "spell_power_multiplier": 2.0
          }
        }
      }
    }
  ]
}
```

</details>


#### `rogues:charge` — 突撃 / Charge

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 突撃 / Charge |
| スキルID・系統 | `rogues:charge` / `spell_power:physical_melee` / tier=3 |
| 効果 | 2秒の自己強化。移動速度・ノックバック耐性の基礎値に+50%。即時の座標移動ではない。 |
| ダメージ・回復式 | 直接ダメージ・回復なし（状態付与／移動）。効果の強度は下記パラメータと効果Java登録に依存。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.4（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `warrior`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク／アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/charge.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/charge.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "rogues:charge",
          "duration": 2.0
        }
      }
    }
  ]
}
```

</details>


#### `rogues:last_stand` — 背水の陣 / Last Stand

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 背水の陣 / Last Stand |
| スキルID・系統 | `rogues:last_stand` / `spell_power:health` / tier=4 |
| 効果 | 足を止めたチャネルで最大HP・ノックバック耐性を1段階+20%、最大5段階まで蓄積し回復。コメントの被ダメージ低減という記述と異なり、登録属性には被ダメージ低減がない。 |
| ダメージ・回復式 | H[health](0.2) 直適用impactsのチャネル係数 C=2.5÷5=0.5。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 2.5秒のチャネル、配信5回。実時間はhaste等で変動。 |
| クールダウン | 基準60秒、進行率比例、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `warrior`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 味方/自己回復に条件付き可。敵味方の関係設定が必要。実戦未検証。 |
| ロール分類（設計上の提案） | タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/last_stand.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/last_stand.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "rogues:last_stand",
          "amplifier": 1,
          "amplifier_cap": 4,
          "apply_mode": "ADD"
        }
      }
    },
    {
      "attribute": "minecraft:max_health",
      "action": {
        "type": "HEAL",
        "heal": {
          "spell_power_coefficient": 0.2
        }
      }
    }
  ]
}
```

</details>


#### `rogues:mortal_strike` — 必殺の一撃 / Mortal Strike

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 必殺の一撃 / Mortal Strike |
| スキルID・系統 | `rogues:mortal_strike` / `spell_power:physical_melee` / tier=4 |
| 効果 | 近接の上段斬りに+50%武器ダメージ、6秒の出血を追加。 |
| ダメージ・回復式 | 近接本体：1.5×V（通常近接式）。 出血：25tickごとに (a+1)×[0.5+1.5×min(v,2)/2]。v=水平速度blocks/s、a=1+floor(0.25P_melee)。最終被ダメージは防御等に依存。 |
| 射程 | 基準range=0ブロック＋entityInteractionRange（通常プレイヤー基準3、装備等で可変） |
| 効果範囲 | target=NONE、近接hitboxで判定。 / 近接形状：[{"width":0.5,"height":1.5,"arc":120.0}]（省略値はschema既定） |
| 詠唱 | 0.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準15秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.4（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `warrior`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`deliver.melee.attacks`のdamage_bonus・hitbox・momentum。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/mortal_strike.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/mortal_strike.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "NONE"
  },
  "deliver": {
    "type": "MELEE",
    "melee": {
      "attacks": [
        {
          "damage_bonus": 0.5,
          "delay": 0.3,
          "hitbox": {
            "width": 0.5,
            "height": 1.5,
            "arc": 120.0
          }
        }
      ]
    }
  },
  "impacts": [
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "spell_engine:bleed",
          "duration": 6.0,
          "amplifier": 1,
          "amplifier_power_multiplier": 0.25
        }
      }
    }
  ]
}
```

</details>


#### `rogues:mutilate` — 切り裂き / Mutilate

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 切り裂き / Mutilate |
| スキルID・系統 | `rogues:mutilate` / `spell_power:physical_melee_dual` / tier=4 |
| 効果 | 両手武器の攻撃力を使って前方を斬る。 |
| ダメージ・回復式 | 近接本体：1×V（通常近接式）。両手合算補正あり。 |
| 射程 | 基準range=0ブロック＋entityInteractionRange（通常プレイヤー基準3、装備等で可変） |
| 効果範囲 | target=NONE、近接hitboxで判定。 / 近接形状：[{"width":0.5,"height":0.2,"arc":160.0}]（省略値はschema既定） |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.4（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `rogue`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`deliver.melee.attacks`のdamage_bonus・hitbox・momentum。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/mutilate.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/mutilate.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "NONE"
  },
  "deliver": {
    "type": "MELEE",
    "melee": {
      "attacks": [
        {
          "delay": 0.5,
          "additional_hits_on_same_target": false,
          "hitbox": {
            "width": 0.5,
            "height": 0.2,
            "arc": 160.0
          }
        }
      ]
    }
  }
}
```

</details>


#### `rogues:shadow_step` — 影渡り / Shadowstep

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 影渡り / Shadowstep |
| スキルID・系統 | `rogues:shadow_step` / `spell_power:physical_melee` / tier=3 |
| 効果 | 捕捉した敵の背後へ転移し1.5秒のshadow_step効果。 |
| ダメージ・回復式 | 直接ダメージ・回復なし（状態付与／移動）。効果の強度は下記パラメータと効果Java登録に依存。 |
| 射程 | 基準range=15ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.4（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `rogue`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/shadow_step.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/shadow_step.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "required": true
    }
  },
  "impacts": [
    {
      "action": {
        "type": "TELEPORT",
        "teleport": {
          "mode": "BEHIND_TARGET",
          "intent": "HARMFUL",
          "behind_target": {}
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "rogues:shadow_step",
          "duration": 1.5
        }
      }
    }
  ]
}
```

</details>


#### `rogues:shock_powder` — 衝撃粉 / Shock Powder

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 衝撃粉 / Shock Powder |
| スキルID・系統 | `rogues:shock_powder` / `spell_power:physical_melee` / tier=2 |
| 効果 | 周囲へ2秒スタン。移動・ジャンプ・プレイヤー行動を阻害。消費粉アイテムは定義されていない。 |
| ダメージ・回復式 | 直接ダメージ・回復なし（状態付与／移動）。効果の強度は下記パラメータと効果Java登録に依存。 |
| 射程 | 基準range=5ブロック |
| 効果範囲 | 自分中心：水平R×1、垂直R×0.5、自分除外 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準16秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `rogue`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン／タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/shock_powder.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/shock_powder.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AREA",
    "area": {
      "vertical_range_multiplier": 0.5
    }
  },
  "impacts": [
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "rogues:shock",
          "duration": 2.0,
          "apply_limit": {
            "health_base": 50.0,
            "spell_power_multiplier": 2.0
          }
        }
      }
    }
  ]
}
```

</details>


#### `rogues:shout` — 威圧の雄叫び / Demoralizing Shout

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 威圧の雄叫び / Demoralizing Shout |
| スキルID・系統 | `rogues:shout` / `spell_power:physical_melee` / tier=3 |
| 効果 | 範囲に微小ダメージと8秒の攻撃力低下。低下量は基礎攻撃属性×20%×段階数、amplifier上限5。 |
| ダメージ・回復式 | D[physical_melee](0.05) |
| 射程 | 基準range=12ブロック |
| 効果範囲 | 自分中心：水平R×1、垂直R×0.5、自分除外 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `warrior`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/shout.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/shout.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AREA",
    "area": {
      "vertical_range_multiplier": 0.5
    }
  },
  "impacts": [
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "rogues:demoralize",
          "duration": 8.0,
          "amplifier": 1,
          "amplifier_cap": 5,
          "apply_mode": "ADD",
          "apply_limit": {
            "health_base": 50.0,
            "spell_power_multiplier": 2.0
          }
        }
      }
    },
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.05,
          "knockback": 0.0
        }
      }
    }
  ]
}
```

</details>


#### `rogues:slice_and_dice` — スライス&ダイス / Slice & Dice

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | スライス&ダイス / Slice & Dice |
| スキルID・系統 | `rogues:slice_and_dice` / `spell_power:physical_melee` / tier=2 |
| 効果 | 10秒のstash効果中に近接命中で攻撃力を積み上げる。各段階で基礎攻撃属性+10%、amplifier上限9、積み増しで持続時間を更新しない。 |
| ダメージ・回復式 | 直接ダメージ・回復なし（状態付与／移動）。効果の強度は下記パラメータと効果Java登録に依存。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準15秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.2（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `rogue`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/slice_and_dice.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/slice_and_dice.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "deliver": {
    "type": "STASH_EFFECT",
    "stash_effect": {
      "id": "rogues:slice_and_dice",
      "triggers": [
        {
          "target_override": "CASTER",
          "type": "MELEE_IMPACT"
        }
      ],
      "consume": 0
    }
  },
  "impacts": [
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "rogues:slice_and_dice",
          "amplifier": 1,
          "amplifier_cap": 9,
          "refresh_duration": false,
          "apply_mode": "ADD"
        }
      }
    }
  ]
}
```

</details>


#### `rogues:throw` — 粉砕の投擲 / Shattering Throw

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 粉砕の投擲 / Shattering Throw |
| スキルID・系統 | `rogues:throw` / `spell_power:physical_melee` / tier=2 |
| 効果 | 武器投擲と8秒の防具弱体化。防具基礎属性-30%×段階数。地形反射1回、チャージで飛距離・出力増加。 |
| ダメージ・回復式 | D[physical_melee](1) |
| 射程 | 基準range=12ブロック、満充填で追加+12 |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 0.5秒で満充填、早放し可（最低充填条件あり）。実時間はhaste等で変動。 |
| クールダウン | 基準8秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `warrior`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン／タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/throw.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/throw.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {}
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "launch_properties": {
        "velocity": 0.8
      },
      "projectile": {
        "homing_angle": 2.0,
        "travel_sound_interval": 8,
        "travel_sound": {
          "id": "rogues:throw"
        },
        "perks": {
          "bounce": 1
        }
      }
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {}
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "rogues:shatter",
          "duration": 8.0,
          "apply_limit": {
            "health_base": 100.0,
            "spell_power_multiplier": 2.0
          }
        }
      }
    }
  ],
  "charge": {
    "bonus": {
      "range_add": 12.0
    }
  }
}
```

</details>


#### `rogues:throw_net` — 投網 / Throw Net

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 投網 / Throw Net |
| スキルID・系統 | `rogues:throw_net` / `spell_power:physical_melee` / tier=2 |
| 効果 | 網を投げ3秒の移動・ジャンプ拘束と小ダメージ。拘束だけでは攻撃・詠唱は止めない。 |
| ダメージ・回復式 | D[physical_melee](0.1) |
| 射程 | 基準range=10ブロック、満充填で追加+12 |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 0.45秒で満充填、早放し可（最低充填条件あり）。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `warrior`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/throw_net.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/throw_net.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "sticky": true
    }
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "projectile": {
        "travel_sound_interval": 8,
        "travel_sound": {
          "id": "rogues:net_travel"
        }
      }
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.1,
          "knockback": 0.1
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "rogues:net_trap",
          "duration": 3.0,
          "apply_limit": {
            "health_base": 100.0,
            "spell_power_multiplier": 2.0
          }
        }
      }
    }
  ],
  "charge": {
    "output_scaling": 0.5,
    "bonus": {
      "range_add": 12.0
    }
  }
}
```

</details>


#### `rogues:vanish` — 雲隠れ / Vanish

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 雲隠れ / Vanish |
| スキルID・系統 | `rogues:vanish` / `spell_power:physical_melee` / tier=4 |
| 効果 | 8秒のステルス。移動基礎値-50%。被弾・攻撃・他の詠唱・アイテム使用で解除。 |
| ダメージ・回復式 | 直接ダメージ・回復なし（状態付与／移動）。効果の強度は下記パラメータと効果Java登録に依存。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準30秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.4（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `rogue`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/rogues/spell/vanish.json](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/generated/data/rogues/spell/vanish.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/resources/assets/rogues/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "rogues:stealth",
          "duration": 8.0
        }
      }
    }
  ]
}
```

</details>


### 4.4 Paladins（15件）


#### `paladins:barrier` — 結界 / Barrier

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 結界 / Barrier |
| スキルID・系統 | `paladins:barrier` / `spell_power:healing` / tier=4 |
| 効果 | 10秒間の結界エンティティ。味方へダメージタグで選ばれた防御を与え、敵を押し戻す。物理ブロックの壁ではない。 |
| ダメージ・回復式 | 直接ダメージ・回復なし（状態付与／移動）。効果の強度は下記パラメータと効果Java登録に依存。 |
| 射程 | 基準range=4ブロック |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 0.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準40秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.4（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `priest`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク／サポート |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/barrier.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/barrier.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

結界の寸法はJava側でwidth=range×2、高さ=range。基準幅8・高さ4。形状と保護は`BarrierEntity.java`参照。

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "SPAWN",
        "spawns": [
          {
            "entity_type_id": "paladins:barrier",
            "time_to_live_seconds": 10
          }
        ]
      }
    }
  ]
}
```

</details>


#### `paladins:battle_banner` — 戦旗 / Battle Banner

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 戦旗 / Battle Banner |
| スキルID・系統 | `paladins:battle_banner` / `spell_power:healing` / tier=4 |
| 効果 | 10秒間の戦旗領域。2秒のバフを10tickごとに更新。攻撃速度・spell haste・ranged haste・ノックバック耐性の基礎値+40%。 |
| ダメージ・回復式 | 直接ダメージ・回復なし（状態付与／移動）。効果の強度は下記パラメータと効果Java登録に依存。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 / クラウド：半径3、垂直倍率0.3、追加半径={"power_coefficient":1.0,"power_cap":4.0}、持続10.0秒、10tick間隔 / クラウド：半径0、垂直倍率1、持続10.0秒、10000tick間隔 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準45秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `paladin`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | サポート／タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`deliver.clouds`の半径・寿命・間隔。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/battle_banner.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/battle_banner.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "deliver": {
    "type": "CLOUD",
    "clouds": [
      {
        "entity_type_id": "paladins:battle_banner",
        "spawn_ticks": 43,
        "despawn_ticks": 43,
        "volume": {
          "radius": 3.0,
          "extra_radius": {
            "power_coefficient": 1.0,
            "power_cap": 4.0
          },
          "area": {
            "vertical_range_multiplier": 0.3
          }
        },
        "time_to_live_seconds": 10.0,
        "impact_tick_interval": 10,
        "placement": {
          "location_offset_by_look": 2.0,
          "location_yaw_offset": 20.0,
          "apply_yaw": true
        }
      },
      {
        "spawn_ticks": 43,
        "despawn_ticks": 43,
        "volume": {
          "radius": 0.0
        },
        "time_to_live_seconds": 10.0,
        "impact_tick_interval": 10000,
        "placement": {
          "location_offset_by_look": 2.0,
          "location_yaw_offset": 20.0,
          "apply_yaw": true
        }
      }
    ]
  },
  "impacts": [
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "paladins:battle_banner",
          "duration": 2.0
        }
      }
    }
  ]
}
```

</details>


#### `paladins:blessed_strikes` — 祝福の一撃 / Blessed Strikes

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 祝福の一撃 / Blessed Strikes |
| スキルID・系統 | `paladins:blessed_strikes` / `spell_power:healing` / tier=2 |
| 効果 | チャネルで近接追加ダメージ用の祝福を蓄える。最大5回分、15秒。近接命中で消費。 |
| ダメージ・回復式 | D[blend（詳細パラメータ参照）](0.5) 直適用impactsのチャネル係数 C=2.5÷5=0.5。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 2.5秒のチャネル、配信5回。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.2（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `paladin`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | アサシン／サポート |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/blessed_strikes.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/blessed_strikes.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "deliver": {
    "type": "STASH_EFFECT",
    "stash_effect": {
      "id": "paladins:blessed_strikes",
      "amplifier": 5,
      "stacking": true,
      "duration": 15.0,
      "triggers": [
        {
          "type": "MELEE_IMPACT"
        }
      ],
      "consumed_next_tick": true
    }
  },
  "impacts": [
    {
      "power_blend": [
        {
          "school": "spell_power:physical_melee",
          "power": true,
          "critical_chance": true,
          "critical_damage": true,
          "weight": 0.33333334
        }
      ],
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.5,
          "knockback": 0.5
        }
      }
    }
  ]
}
```

</details>


#### `paladins:circle_of_healing` — 癒しの輪 / Circle of Healing

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 癒しの輪 / Circle of Healing |
| スキルID・系統 | `paladins:circle_of_healing` / `spell_power:healing` / tier=3 |
| 効果 | 自分と周辺の味方を範囲回復。 |
| ダメージ・回復式 | H[healing](0.4) |
| 射程 | 基準range=8ブロック |
| 効果範囲 | 自分中心：水平R×1、垂直R×0.6、自分含む |
| 詠唱 | 0.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準10秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `priest`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 味方/自己回復に条件付き可。敵味方の関係設定が必要。実戦未検証。 |
| ロール分類（設計上の提案） | サポート |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/circle_of_healing.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/circle_of_healing.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AREA",
    "area": {
      "vertical_range_multiplier": 0.6,
      "include_caster": true
    }
  },
  "impacts": [
    {
      "action": {
        "type": "HEAL",
        "heal": {
          "spell_power_coefficient": 0.4
        }
      }
    }
  ]
}
```

</details>


#### `paladins:divine_protection` — 聖なる守護 / Divine Protection

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 聖なる守護 / Divine Protection |
| スキルID・系統 | `paladins:divine_protection` / `spell_power:healing` / tier=3 |
| 効果 | 8秒の自己防御。次の攻撃を段階数分防ぐ、最大3回。 |
| ダメージ・回復式 | a=min(floor(0.5P_healing),2)、防御回数=a+1。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準30秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `paladin`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/divine_protection.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/divine_protection.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "paladins:divine_protection",
          "duration": 8.0,
          "amplifier_power_multiplier": 0.5,
          "amplifier_cap": 2
        }
      }
    }
  ]
}
```

</details>


#### `paladins:flash_heal` — 瞬間回復 / Flash Heal

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 瞬間回復 / Flash Heal |
| スキルID・系統 | `paladins:flash_heal` / `spell_power:healing` / tier=2 |
| 効果 | 対象味方を回復。対象不在時は自己回復。 |
| ダメージ・回復式 | H[healing](1.2) |
| 射程 | 基準range=16ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 0.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準6秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.2（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `paladin`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 味方/自己回復に条件付き可。敵味方の関係設定が必要。実戦未検証。 |
| ロール分類（設計上の提案） | サポート |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/flash_heal.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/flash_heal.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "sticky": true,
      "use_caster_as_fallback": true
    }
  },
  "impacts": [
    {
      "action": {
        "type": "HEAL",
        "heal": {
          "spell_power_coefficient": 1.2
        }
      }
    }
  ]
}
```

</details>


#### `paladins:heal` — 回復 / Heal

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 回復 / Heal |
| スキルID・系統 | `paladins:heal` / `spell_power:healing` / tier=0 |
| 効果 | 対象味方を回復。対象不在時は自己回復。 |
| ダメージ・回復式 | H[healing](0.5) |
| 射程 | 基準range=16ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 1秒。実時間はhaste等で変動。 |
| クールダウン | 基準4秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 聖ワンド。武器Java登録とweaponタグを照合。 |
| PvP | 味方/自己回復に条件付き可。敵味方の関係設定が必要。実戦未検証。 |
| ロール分類（設計上の提案） | サポート |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/heal.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/heal.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "sticky": true,
      "use_caster_as_fallback": true
    }
  },
  "impacts": [
    {
      "action": {
        "type": "HEAL",
        "heal": {
          "spell_power_coefficient": 0.5
        }
      }
    }
  ]
}
```

</details>


#### `paladins:holy_beam` — 神聖の光 / Holy Light

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 神聖の光 / Holy Light |
| スキルID・系統 | `paladins:holy_beam` / `spell_power:healing` / tier=2 |
| 効果 | 直線上の味方を回復し敵へダメージを与えるチャネル。 |
| ダメージ・回復式 | H[healing](0.4) D[healing](0.8) 直適用impactsのチャネル係数 C=5÷25=0.2。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=32ブロック |
| 効果範囲 | 視線上のBEAM。描画widthは当たり判定半径ではない。壁・交差対象処理はBeam/TargetHelper。 |
| 詠唱 | 5秒のチャネル、配信25回。実時間はhaste等で変動。 |
| クールダウン | 基準10秒、進行率比例、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.2（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `priest`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | サポート |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/holy_beam.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/holy_beam.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "BEAM",
    "beam": {
      "color_rgba": 4291585791,
      "flow": 1.5,
      "block_hit": {}
    }
  },
  "impacts": [
    {
      "action": {
        "type": "HEAL",
        "heal": {
          "spell_power_coefficient": 0.4
        }
      }
    },
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.8,
          "knockback": 0.5
        }
      }
    }
  ]
}
```

</details>


#### `paladins:holy_shock` — 神聖の衝撃 / Holy Shock

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 神聖の衝撃 / Holy Shock |
| スキルID・系統 | `paladins:holy_shock` / `spell_power:healing` / tier=1 |
| 効果 | 味方なら回復、敵ならダメージ。敵味方判定設定が必須。 |
| ダメージ・回復式 | H[healing](0.4) D[healing](0.8) |
| 射程 | 基準range=16ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 1.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準3秒、haste適用が既定、共有group=`weapon`。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.2（設定・モードによる免除あり）。 |
| 対応武器 | 聖杖。武器Java登録とweaponタグを照合。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | サポート |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/holy_shock.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/holy_shock.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "sticky": true,
      "use_caster_as_fallback": true
    }
  },
  "impacts": [
    {
      "action": {
        "type": "HEAL",
        "heal": {
          "spell_power_coefficient": 0.4
        }
      }
    },
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.8,
          "knockback": 0.5
        }
      }
    }
  ]
}
```

</details>


#### `paladins:immolation` — 業火 / Immolation

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 業火 / Immolation |
| スキルID・系統 | `paladins:immolation` / `spell_power:healing` / tier=4 |
| 効果 | 周囲の敵にダメージ・4秒炎上、周囲の味方と自分を回復。チャージで半径拡大。 |
| ダメージ・回復式 | D[blend（詳細パラメータ参照）](1.2)、吸収・条件は下記 H[blend（詳細パラメータ参照）](0.5) |
| 射程 | 基準range=2ブロック、満充填で追加+3 |
| 効果範囲 | 自分中心：水平R×1、垂直R×0.5、自分含む |
| 詠唱 | 1秒で満充填、早放し可（最低充填条件あり）。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `paladin`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク／サポート |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/immolation.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/immolation.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AREA",
    "area": {
      "vertical_range_multiplier": 0.5,
      "include_caster": true
    }
  },
  "impacts": [
    {
      "power_blend": [
        {
          "school": "spell_power:physical_melee",
          "power": true,
          "critical_chance": true,
          "critical_damage": true,
          "weight": 0.33333334
        }
      ],
      "target_modifiers": [
        {
          "conditions": [
            {
              "entity_type": "#minecraft:undead"
            }
          ],
          "modifier": {
            "power_multiplier": 0.5
          }
        },
        {
          "conditions": [
            {
              "entity_type": "#minecraft:undead"
            }
          ],
          "modifier": {
            "critical_chance_bonus": 1.0
          }
        }
      ],
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 1.2
        }
      }
    },
    {
      "action": {
        "type": "FIRE",
        "fire": {
          "duration": 4.0
        }
      }
    },
    {
      "power_blend": [
        {
          "school": "spell_power:physical_melee",
          "power": true,
          "critical_chance": true,
          "critical_damage": true,
          "weight": 0.33333334
        }
      ],
      "action": {
        "type": "HEAL",
        "heal": {
          "spell_power_coefficient": 0.5
        }
      }
    }
  ],
  "charge": {
    "min_release_ratio": 0.25,
    "output_scaling": 0.6,
    "bonus": {
      "range_add": 3.0
    }
  }
}
```

</details>


#### `paladins:judgement` — 裁き / Judgement

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 裁き / Judgement |
| スキルID・系統 | `paladins:judgement` / `spell_power:physical_melee` / tier=3 |
| 効果 | 対象位置へ落下攻撃、範囲ダメージと3秒スタン。 |
| ダメージ・回復式 | D[blend（詳細パラメータ参照）](0.9)、吸収・条件は下記 |
| 射程 | 基準range=16ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 / 命中点周辺の追加AoE：半径6、減衰=SQUARED |
| 詠唱 | 0.5秒。実時間はhaste等で変動。 |
| クールダウン | 基準15秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `paladin`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | タンク |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`area_impact.radius`。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/judgement.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/judgement.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "required": true,
      "sticky": true
    }
  },
  "deliver": {
    "type": "METEOR",
    "meteor": {
      "launch_height": 12.0,
      "launch_properties": {
        "velocity": 1.2
      },
      "projectile": {}
    }
  },
  "impacts": [
    {
      "power_blend": [
        {
          "school": "spell_power:healing",
          "power": true,
          "weight": 0.33333334
        }
      ],
      "target_modifiers": [
        {
          "conditions": [
            {
              "entity_type": "#minecraft:undead"
            }
          ],
          "modifier": {
            "power_multiplier": 0.5
          }
        }
      ],
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.9
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "paladins:judgement",
          "duration": 3.0,
          "apply_limit": {
            "health_base": 50.0,
            "spell_power_multiplier": 2.0
          }
        }
      }
    }
  ],
  "area_impact": {
    "radius": 6.0,
    "area": {
      "distance_dropoff": "SQUARED"
    }
  }
}
```

</details>


#### `paladins:levitate` — 浮遊 / Levitate

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 浮遊 / Levitate |
| スキルID・系統 | `paladins:levitate` / `spell_power:healing` / tier=2 |
| 効果 | 4回の上向き速度付与で浮上し、5秒の重力軽減。登録値は重力×0.01（コメントの0.05とは異なる）。 |
| ダメージ・回復式 | 直接ダメージ・回復なし（状態付与／移動）。効果の強度は下記パラメータと効果Java登録に依存。 直適用impactsのチャネル係数 C=1.5÷4=0.375。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 1.5秒のチャネル、配信4回。実時間はhaste等で変動。 |
| クールダウン | 基準24秒、進行率比例、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `priest`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 移動・自己強化・敵拘束等として条件付き可。関係判定と解除条件に従う。実戦未検証。 |
| ロール分類（設計上の提案） | サポート |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/levitate.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/levitate.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "VELOCITY",
        "velocity": {
          "frame": "LOOK",
          "push": {
            "x": 0.0,
            "y": 0.15,
            "z": 0.0
          },
          "reset_velocity": true,
          "intent": "HELPFUL"
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "paladins:levitate",
          "duration": 5.0
        }
      }
    }
  ]
}
```

</details>


#### `paladins:lightwell` — 光の泉 / Lightwell

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 光の泉 / Lightwell |
| スキルID・系統 | `paladins:lightwell` / `spell_power:healing` / tier=4 |
| 効果 | 回復を行う固定の泉1体を召喚。非攻撃対象、活動12秒。味方を自動捕捉。 |
| ダメージ・回復式 | 召喚体へ回復属性加算0.5P_healing、使用スキルはH_healing(0.35)。基礎登録値・AI頻度込みの総回復量は未検証。 |
| 射程 | 基準range=0ブロック。移動距離・設置距離を意味しない。 |
| 効果範囲 | 基本対象は自分。設置・召喚の位置は別定義。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準45秒、haste非適用。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.3（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `priest`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 召喚主の関係・召喚AIの敵味方判定を設定すれば条件付き可。実戦・拠点占有判定は未検証。 |
| ロール分類（設計上の提案） | サポート |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`impacts[].action.summon`のspawn_count・寿命・attribute_scaling・actions。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/lightwell.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/lightwell.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "impacts": [
    {
      "action": {
        "type": "SUMMON",
        "summon": {
          "entity_type_id": "paladins:lightwell",
          "behaviour": {
            "is_attackable": false,
            "movement": {
              "can_move": false,
              "affected_by_gravity": false,
              "is_pushable": false,
              "collision": "NONE"
            },
            "targeting": {
              "revenge": false,
              "attack_with_owner": false,
              "automatic_targeting": "FRIENDLY",
              "look_around": false,
              "detection_range": {
                "mode": "MAXIMUM_ACTION_RANGE"
              },
              "clear_condition": {
                "on_action_completed": [
                  {
                    "action_type": "SPELL_CAST"
                  }
                ]
              }
            },
            "lifespan": {
              "spawn_ticks": 20,
              "active_seconds": 12,
              "despawn_ticks": 20
            },
            "actions": [
              {
                "type": "SPELL_CAST",
                "spell_cast": {
                  "spell_id": "paladins:lightwell_heal",
                  "cooldown": 30
                }
              }
            ]
          },
          "attribute_scaling": {
            "entries": [
              {
                "attribute_id": "spell_power:healing",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:healing",
                    "operation": "ADD_VALUE",
                    "base": 0.0,
                    "coefficient": 0.5
                  }
                ]
              },
              {
                "attribute_id": "spell_power:haste",
                "modifiers": [
                  {
                    "attribute_id": "spell_power:haste",
                    "operation": "ADD_VALUE",
                    "base": -100.0,
                    "coefficient": 1.0
                  }
                ]
              }
            ]
          },
          "placements": [
            {
              "location_offset_by_look": 1.5,
              "apply_yaw": true
            }
          ]
        }
      }
    }
  ]
}
```

</details>


#### `paladins:lightwell_heal` — 回復 / Heal

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 回復 / Heal |
| スキルID・系統 | `paladins:lightwell_heal` / `spell_power:healing` / tier=0 |
| 効果 | 光の泉が使用する回復。通常のプレイヤー用装備・書の割り当ては見つからない。 |
| ダメージ・回復式 | H[healing](0.35) |
| 射程 | 基準range=12ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 |
| 詠唱 | 即時（duration既定0）。実時間はhaste等で変動。 |
| クールダウン | 基準1.5秒、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | 消費アイテム指定なし。耐久1、exhaust 0.1（設定・モードによる免除あり）。 |
| 対応武器 | 光の泉の内部詠唱。プレイヤー用武器の標準割り当てなし。 |
| PvP | 召喚物の味方回復として条件付き可。通常プレイヤー用としては未割り当て。実戦未検証。 |
| ロール分類（設計上の提案） | サポート（内部用） |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/lightwell_heal.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/lightwell_heal.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "required": true
    }
  },
  "impacts": [
    {
      "action": {
        "type": "HEAL",
        "heal": {
          "spell_power_coefficient": 0.35
        }
      }
    }
  ]
}
```

</details>


#### `paladins:penance` — 贖罪 / Penance

| 項目 | 内容 |
|---|---|
| スキル名（日／英） | 贖罪 / Penance |
| スキルID・系統 | `paladins:penance` / `spell_power:healing` / tier=3 |
| 効果 | 敵へ3発の聖弾。各命中の周囲8ブロックに味方用の6秒吸収シールドを配る。 |
| ダメージ・回復式 | D[healing](0.55) 吸収量=max(既存吸収,2×(a+1))。aの加算・capはstatus_effect欄。 直適用impactsのチャネル係数 C=1.5÷3=0.5。この係数を状態効果の段階数や近接本体へ一律に掛けない。 |
| 射程 | 基準range=20ブロック |
| 効果範囲 | 照準対象／投射軌道。球状AoE指定なし（area_impactがある場合は下記）。 / 命中点周辺の追加AoE：半径8、減衰=NONE、DAMAGE時にSTATUS_EFFECTのみ放射 |
| 詠唱 | 1.5秒のチャネル、配信3回。実時間はhaste等で変動。 |
| クールダウン | 基準12秒、進行率比例、haste適用が既定。他技能・アイテムロックも別に影響。 |
| 消費 | `runes:healing_stone`×1（成功時に消費）。耐久1、exhaust 0.2（設定・モードによる免除あり）。 |
| 対応武器 | 対応書タグ `priest`。MAGIC互換の武器コンテナ（近接武器も含む）経由。特定武器専用の条件はスキルJSONにない。 |
| PvP | 対敵に条件付き可。範囲/単体の関係判定・PvP設定に従う。実戦未検証。 |
| ロール分類（設計上の提案） | サポート |
| 性能変更方法 | 第5章のdatapackで同一IDを上書き：`active.cast.duration`、`cost.cooldown.duration`、`range`、`impacts[].action`のdamage/heal係数・status_effect持続/段階、`area_impact.radius`。効果固有の属性補正はeffects設定／Java。 |
| 参照元 | [data/paladins/spell/penance.json](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/generated/data/paladins/spell/penance.json)（jar内部も同一パス）／[言語](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/resources/assets/paladins/lang/ja_jp.json)。 |

<details>
<summary>詳細パラメータ（jarから抽出・視覚/音声省略）</summary>

```json
{
  "target": {
    "type": "AIM",
    "aim": {
      "sticky": true
    }
  },
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "launch_properties": {
        "velocity": 0.8
      },
      "projectile": {
        "homing_angle": 16.0
      }
    }
  },
  "impacts": [
    {
      "action": {
        "type": "DAMAGE",
        "damage": {
          "spell_power_coefficient": 0.55,
          "knockback": 0.2
        }
      }
    },
    {
      "action": {
        "type": "STATUS_EFFECT",
        "status_effect": {
          "effect_id": "paladins:priest_absorption",
          "duration": 6.0,
          "amplifier": 1,
          "amplifier_power_multiplier": 0.1,
          "amplifier_cap": 2,
          "amplifier_cap_power_multiplier": 0.3,
          "apply_mode": "ADD"
        }
      }
    }
  ],
  "area_impact": {
    "triggering_action_type": "DAMAGE",
    "execute_action_type": "STATUS_EFFECT",
    "radius": 8.0
  }
}
```

</details>


## 5. 性能変更・チャンピオン化の方法（設計案、今回は未実装）

### JSONで変更できる部分

- 競技用datapackに `data/<namespace>/spell/<id>.json` を同一IDで配置して上書き。例：`data/rogues/spell/shock_powder.json`。元JSONをコピーして必要な数値だけ変え、配信・対象・効果の構造を残す。JSON断片だけを置く方法ではない。
- ダメージ・回復は`spell_power_coefficient`、詠唱は`active.cast.duration`、チャネル回数は`active.cast.channel.ticks`、CDは`cost.cooldown.duration`。チャネル回数の変更は出力補正にも関わる。
- 射程は`range`、近接は`range_mechanic`とプレイヤーのentityInteractionRange、範囲は`target.area`や`area_impact`、設置物は`deliver.clouds[].volume`。メイジのビーム描画幅だけを変更してAoEが変わるとは限らない。
- 消費ルーンは`cost.item.id/amount/consume`。ルーンを廃止するなら既定`spell_cost_item_allowed`等の全体設定も候補。耐久とexhaustは別に調整する。
- 召喚の数・寿命・AI行動は`impacts[].action.summon`。既存エンティティのJava既定属性にattribute_scalingの加算が入るため、係数だけで最終HP等を断定しない。
- 武器への割り当ては`spell_assignments`のリソース、Spell Containerコンポーネント、対応するspellタグ／書タグ、fallback設定を利用する。通常書の学習上限・装備枠・コンテナ制限を確認する。任意MODの技能を混在させるだけで通常入手できるとは限らない。
- 状態効果の登録属性は各MODの`effects`設定（ConfigManager）で変更可能なものがある。装備値は`equipment_v2`、全体挙動は`tweaks`等。実際に生成されるファイル名・再読込の扱いは起動未検証。
- ブロック以外のentity・特殊防御・拘束解除・チケット連携はJava実装／追加機構が必要になる場合がある。新規MODの導入やバージョン変更は今回提案段階に留める。

基盤の読み込み根拠：[SpellAssignments.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/container/SpellAssignments.java)、[SpellRegistry.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/registry/SpellRegistry.java)、[FallbackConfig.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/config/FallbackConfig.java)。

### 設定だけでは意味が変わらない／コードも確認すべきもの

- 拘束：Frozen、Shock、Judgementは解除・行動禁止内容が異なる。Net/Bear Trapはrootなので攻撃を止めるスタンではない。
- Frost Shield：効果クラスが空でも無効果とは限らず、登録・mixin側が防御を実行する。
- Divine Protection：amplifierの見かけ値と防御回数を取り違えない。
- Penance：通常回復ではなく吸収。ダメージ中心の8ブロック範囲に味方用効果を配る。
- Last Stand：コメントに被ダメージ減の説明があっても、選択版の登録属性は最大HPとノックバック耐性。説明より実装を優先。
- Levitate：コメントに重力-95%の説明があっても実際の登録値は-99%。

## 6. 4ロールへの分類と採用方針

分類はMODが公式に固定したロールではなく、STATEFULの3vs3ルール向けの設計判断。全スキルの分類は各表にも記載。

| ロール | 優先候補（スキルID） | 拠点戦での役割・懸念 |
|---|---|---|
| アサシン | `rogues:shadow_step`, `rogues:vanish`, `rogues:mutilate`, `rogues:mortal_strike`, `rpg_series:swift_strikes`, `rpg_series:swipe`, `rpg_series:thrust` | 後衛への接近・短時間の集中火力。連続拘束から確殺になる組合せ、ステルス中の拠点占有は要制限。 |
| メイジ | `wizards:fire_blast`, `wizards:fire_meteor`, `wizards:fire_slash`, `wizards:arcane_beam`, `wizards:arcane_missile`, `wizards:frost_blizzard` | 遠距離牽制・複数対象への圧力。狭い拠点に壁・隕石・召喚を重ねると過剰な面制圧になりやすい。 |
| タンク | `rogues:last_stand`, `rogues:throw_net`, `rogues:shout`, `paladins:divine_protection`, `paladins:judgement`, `paladins:barrier`, `rpg_series:smash` | 拠点維持・敵の侵入阻止・味方への剥がし。永久拘束、長時間無敵、地形への押し込みを避ける。 |
| サポート | `paladins:flash_heal`, `paladins:circle_of_healing`, `paladins:holy_beam`, `paladins:penance`, `paladins:battle_banner`, `paladins:lightwell` | 回復・吸収・速度強化。回復と無敵と結界を同時に積み過ぎるとチケットが動かない。 |

## 7. チャンピオン構成案

すべて既存技能を使う**設計案**。追加の属性・装備制限・専用書/コンテナを後で用意する前提で、今回導入・実装はしていない。異なる書・MODにまたがる構成は、標準入手のまま使えると保証しない。まず1通常技＋2技能＋1必殺技程度に制限し、全スキルを常時持たせない。

| チャンピオン | ロール | 通常技／技能1／技能2／必殺技候補 | 運用・弱点 |
|---|---|---|---|
| 影刃 | アサシン | `rpg_series:swift_strikes` / `rogues:shadow_step` / `rogues:vanish` / `rogues:mutilate` | 支援役へ接近し短時間で撤退。クールダウン中の正面戦は弱くする。両手武器属性を固定して火力上振れを抑える。 |
| 氷術師 | メイジ | `wizards:frost_shard` / `wizards:frost_lance` / `wizards:frost_nova` / `wizards:frost_blizzard` | 遠隔牽制と拠点入口の妨害。凍結が直接被弾で解除される点を利用し、拘束と火力を分担。Nova・BlizzardのPvP拘束時間は短縮を検討。 |
| 火術師 | メイジ | `wizards:fireball` / `wizards:fire_slash` / `wizards:fire_wall` / `wizards:fire_meteor` | 遮蔽物の少ない通路に強い。回復・離脱を持たせず、火壁と隕石の同時維持を競技用CDで制限する案。 |
| 鉄衛 | タンク | `rpg_series:smash` / `rogues:throw_net` / `rogues:shout` / `rogues:last_stand` | 敵前衛を引き留め、味方後衛を守る。Last Standは最大HP参照回復のため、HPを上げた際の相互増幅を測る。 |
| 聖盾 | タンク／支援 | `rpg_series:ground_slam` / `paladins:flash_heal` / `paladins:divine_protection` / `paladins:barrier` | 拠点内の持久戦向け。結界中の占有・無敵中の占有を許可するかルールで決め、自己回復と防御の常時循環を防ぐ。 |
| 聖詠 | サポート | `paladins:holy_shock` / `paladins:flash_heal` / `paladins:penance` / `paladins:circle_of_healing` | 単体回復・攻撃起点の吸収・範囲回復を使い分ける。移動逃走技を持たせず、アサシンに狙われる構造にする。 |
| 旗手 | サポート | `paladins:heal` / `paladins:battle_banner` / `paladins:levitate` / `paladins:lightwell` | 拠点設置支援。旗・泉を壊せない既定挙動は防衛有利なので、短寿命化・再使用制約を試す。 |

### 3人編成の例

- **基準編成：鉄衛＋氷術師＋聖詠。** 拠点保持・範囲牽制・回復を1枠ずつ。最初の調整基準として同編成ミラーで測定する。
- **機動編成：影刃＋氷術師＋聖詠。** タンク不在を転移と側面攻撃で補い、相手支援役の排除から人数差で拠点を奪う。
- **攻城編成：鉄衛＋火術師＋旗手。** 旗のhasteと火力で短時間に拠点を押す。常設クラウド・召喚物の数と描画負荷を測る。

### チケット制で先に決めるルール（提案）

1. 占有判定は生存・非観戦のプレイヤーだけを数え、召喚物・罠・泉・結界は人数に含めない。これらMODにSTATEFULのチケットや占有判定が実装されているわけではない。
2. 死亡・リスポーン・ラウンド終了時の召喚物・罠・状態効果・継続ダメージ・CDをどうリセットするか定義する。死亡者の火壁でチケットが減り続ける挙動をテストする。
3. まずHP・防具・攻撃力・spell power・haste・critを固定。高いhasteで回復・CD・チャネルが同時に変わるため、係数だけ調整して公平性が得られるとは限らない。
4. PvP拘束の持続は1〜1.5秒程度から試すという設計案。現行値の3〜6秒をそのまま採用するかは6人実戦で判断する。拘束の連続耐性は別実装が必要で、既存の標準機能として保証しない。
5. 回復・吸収・無敵で決着しなくなる場合は、戦闘中の回復量・拠点内効果・必殺技CDを見直す。チケットの減少速度・キル加点との釣合いは未検証。
6. 小規模地形で複数の火壁・Blizzard・召喚・反射弾を同時に使い、サーバーtick時間とクライアントFPSを測る。現在のMacで軽快に動くという保証はない。

## 8. 未確認事項と検証チェックリスト

- 本調査は静的解析。4 MOD＋全依存の26.2での起動、Fabric 0.19.3での実戦、実機のFPS/TPSは未検証。
- 調査時点でワールドやMinecraft設定は一切変更していない。データパック・専用書・追加MODも導入していない。
- 防具・耐性・crit・エンチャント・装備・外部スキルツリーを含む最終ダメージ、総回復、AIの実攻撃頻度・経路、地形・壁への衝突判定は未検証。
- 混合属性の最終倍率は上記コード式に従うが、外部MODのpowerプロバイダと装備込みの実値は未検証。
- JSONにないものをスキル名から補っていない。例えばShock Powderに粉消費を仮定せず、Fireballに爆風を仮定していない。
- 召喚のplacements配列長は召喚数ではない。選択版のspawn_count/group_countが数を決め、placementsを循環して配置する。
- チケット、占有、死亡時一括処理、重複CC耐性、チャンピオン選択制はこの4 MODのスキルデータだけでは完成しない。別途ゲームルールの設計と実装が必要。

## 9. 主要ソース索引

- [Spell.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/Spell.java)：schema。
- [SpellImpacts.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/impact/SpellImpacts.java)：formula。
- [SpellParameters.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/SpellParameters.java)：parameters。
- [SpellExecution.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/SpellExecution.java)：execution。
- [EntityRelations.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/target/EntityRelations.java)：relations。
- [Melee.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/delivery/melee/Melee.java)：melee。
- [ExternalSpellSchools.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/ExternalSpellSchools.java)：schools。
- [SpellCost.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/cost/SpellCost.java)：cost。
- [Ammo.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/cost/Ammo.java)：ammo。
- [ServerConfig.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/config/ServerConfig.java)：config。
- [SpellAssignments.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/container/SpellAssignments.java)：assignment。
- [Weapons.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/rpg_series/item/Weapons.java)：weapons。
- [BleedStatusEffect.java](https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/effect/BleedStatusEffect.java)：bleed。
- [WizardSpells.java](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/java/net/wizards/content/WizardSpells.java)。
- [WizardWeapons.java](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/java/net/wizards/item/WizardWeapons.java)。
- [WizardsEffects.java](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/java/net/wizards/effect/WizardsEffects.java)。
- [LivingEntityFrostShield.java](https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/java/net/wizards/mixin/effect/LivingEntityFrostShield.java)。
- [RogueSpells.java](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/java/net/rogues/util/RogueSpells.java)。
- [RogueWeapons.java](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/java/net/rogues/item/RogueWeapons.java)。
- [RogueEffects.java](https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/java/net/rogues/effect/RogueEffects.java)。
- [PaladinSpells.java](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/java/net/paladins/content/PaladinSpells.java)。
- [PaladinWeapons.java](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/java/net/paladins/item/PaladinWeapons.java)。
- [PaladinEffects.java](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/java/net/paladins/effect/PaladinEffects.java)。
- [PriestAbsorptionStatusEffect.java](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/java/net/paladins/effect/PriestAbsorptionStatusEffect.java)。
- [BarrierEntity.java](https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/java/net/paladins/entity/BarrierEntity.java)。
- [SpellEngine公式配布](https://modrinth.com/mod/spell-engine)。選択版の個別リンク・jar URL・ハッシュは第1章。
- [Wizards公式配布](https://modrinth.com/mod/wizards)。選択版の個別リンク・jar URL・ハッシュは第1章。
- [Rogues公式配布](https://modrinth.com/mod/rogues-and-warriors)。選択版の個別リンク・jar URL・ハッシュは第1章。
- [Paladins公式配布](https://modrinth.com/mod/paladins-and-priests)。選択版の個別リンク・jar URL・ハッシュは第1章。
- [SpellPower：Result/critの実装](https://github.com/ZsoltMolnarrr/SpellPower/blob/0c0abd791be50277e2291288b4e3172a900b0607/common/src/main/java/net/spell_power/api/SpellPower.java)（補助参照、タグ1.6.1+26.2-fabric）。

再現方法：Modrinth version APIからgame_versionsに26.2、loadersにfabricを持つ最新公開版を選択→primary jarを取得→SHA-512一致確認→JSON・言語を展開→対応Gitタグを固定→全spell JSONを構造比較→Javaの既定値・計算経路・装備登録と照合。調査用取得物と生成スクリプトは`work/stateful-skills/`に保持。
