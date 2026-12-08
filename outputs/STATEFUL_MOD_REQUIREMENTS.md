# STATEFUL 戦闘基盤MODの技術調査

対象：Minecraft Java 26.2 / Fabric Loader 0.19.3。調査日：2026-11-25（日本時間）。
起動設定 `stateful - WorldEdit`、ワールド `stateful` を将来Fabric専用サーバーへ移す計画を前提とする。

**調査のみ実施。MinecraftへのMOD導入、起動、ワールド・起動設定・MOD構成の変更は行っていない。**

## 1. 調査対象MODとバージョン

前回の調査用ディレクトリ `work/stateful-skills/` に取得済みの26.2/Fabric primary jarを再利用し、Modrinth公開SHA-512と再照合した。新たなクラス解析結果は `work/stateful-requirements/` に保存した。GitHubのブランチ先端ではなく対応リリースタグを固定している。

| MOD | 解析jar内version | Modrinth version ID | Fabric Loader要求 | Java要求 | ソースcommit |
|---|---|---|---|---|---|
| SpellEngine | `1.10.9+26.2` | [QBsRwj9A](https://modrinth.com/mod/spell-engine/version/QBsRwj9A) | `>=0.19.3` | `>=25` | `d3cba71b726c6fcfb129969f7eeb679faa5ee8ed` |
| Wizards | `3.1.3.003+26.2` | [P9kBKtsV](https://modrinth.com/mod/wizards/version/P9kBKtsV) | `>=0.19.3` | `>=25` | `92265e6a66f16fba1aa301484d38f994542f541f` |
| Rogues | `3.1.3.003+26.2` | [rlNs4IpI](https://modrinth.com/mod/rogues-and-warriors/version/rlNs4IpI) | `>=0.19.3` | `>=25` | `04a56dbb00c81899341780549ef6513458950216` |
| Paladins | `3.1.3.003+26.2` | [efOiZaIv](https://modrinth.com/mod/paladins-and-priests/version/efOiZaIv) | `>=0.19.3` | `>=25` | `f2a63f659556417dc099576c61e3ee808cf022ca` |

### 調査精度

- **[M] メタデータ確認**：4 jarのfabric.mod.json、配布対象、依存条件。
- **[J] jar確認**：全62件のspell JSON、言語・タグ・アイテム関連データ。対応Gitタグの生成JSONと62/62件が構造一致。
- **[B] 配布クラス確認**：`javap -c -p`でSpell Engineの`SummonedEntity`、`SpellImpacts`、`SpellCastInteractor`、`SpellEngineCommands`、`Spell$Impact$Action`、`SpellDataComponents`等を確認。特にLightwellのALLY除外、所有技能チェック、impact前の関係判定をjar側で照合。
- **[S] 固定ソース確認**：以下の実装経路。全クラスのバイトコードとソースの完全同一性を証明したわけではない。
- **[T] 実機テスト**：今回はすべて未実施。◎や○も起動・6人対戦を検証済みという意味ではない。

補助参照：公式SpellPowerの `1.6.1+26.2-fabric` タグ。SpellPowerの依存jar一式を起動して確認したわけではない。既存の全スキル調査は `STATEFUL_SKILLS.md` を参照。本書は特にチーム判定・回復召喚・CDリセットの制約を詳しく補足する。

### 直接依存（選択jar内の宣言）

- **SpellEngine**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`fabric-api *`、`java >=25`、`cloth-config >=26.2.155`、`player_animation_library *`、`spell_power >=1.6.1+26.2`。
- **Wizards**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`fabric-api *`、`java >=25`、`armor_model_api >=1.1.0+26.2`、`spell_engine >=1.10.5+26.2`、`runes >=1.3.2+26.2`、`structure_pool_api *`。
- **Rogues**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`java >=25`、`fabric-api *`、`armor_model_api >=1.1.0+26.2`、`spell_engine >=1.10.5+26.2`、`structure_pool_api *`。
- **Paladins**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`armor_model_api >=1.1.0+26.2`、`spell_engine >=1.10.5+26.2`、`spell_power *`、`runes >=1.3.2+26.2`、`structure_pool_api *`、`fabric-api *`、`java >=25`。

依存の推移解決、同一クライアントMODセット、専用サーバーの起動確認は未実施。古い記事の依存一覧より選択jarを優先する。WorldEditと同居すること、6人の端末で同じ構成を使えることは別の互換性試験が必要。

## 2. エグゼクティブサマリー

**結論：Spell Engineは「条件付き採用・PoCへ進める」と判断する。現時点で本番採用確定とはしない。**

技能定義、プレイヤーごとの所持技能、係数・CD・射程、バニラteam連携は戦闘基盤として有用。既存のWizards/Rogues/Paladinsを全部そのまま入れるより、Spell Engineを基盤とし、競技に使う技能を明示して限定する構成が適する。

必須条件のうち、次は標準JSONだけで満たしたと判定できない。

1. **被弾中断をスキルごとに指定するプロパティが見つからない。** 被弾イベントと現在詠唱IDを結ぶ独自MODが必要。
2. **技能ごとのブロック破壊・ブロック許可リスト・領域保護は標準機能にない。** 初期版を非破壊技能に限定すれば進めるが、破壊を採用する際は別の破壊処理が必要。
3. **完全なFFゼロには標準impact外の経路も対処が必要。** 通常のSpell Engine impactは敵味方を見てからDAMAGE/FIRE/STATUS_EFFECT等を実行する。しかし、付与済みの炎上・毒・出血、召喚AIや攻撃主体、通常の矢・バニラ攻撃、チーム変更後の残留効果は別に検証する必要がある。
4. **Lightwellの自動回復に実装上の不整合候補がある。** 所有者以外の候補はFRIENDLYだけを採用し、FF無効チームのALLYを含めない分岐をjarでも確認。標準の直接回復はALLYを回復可能なので、当面はLightwellを不採用にするかJava側を修正する。
5. **6人専用サーバー、悪条件時の同期・負荷は未検証。** 最大人数を制限するコードは見つからないが、正常動作・性能を静的解析から保証できない。

チケット・拠点・試合進行は予定どおりデータパックへ置き、被弾中断、厳密FF、領域つき地形破壊、戦闘イベントの橋渡しだけを小規模な専用Fabric MODへ分離するのが現実的。

評価は **◎標準機能、○設定/JSON、△コマンド/データパック補完、×独自MODまたは困難、？情報不足/実機未検証**。複数記号は対象経路を区別したもので、曖昧な合格扱いではない。

## 3. Sランク要件の評価一覧

| ID | 要件 | 評価 | 静的解析の結論 | 本番前の確認 |
|---|---|---|---|---|
| S01 | 環境互換性 | ◎ [M] / ？ [T] | 4 MODに26.2/Fabric版、Loader >=0.19.3・Java >=25を宣言 | 全依存・WorldEdit同居の起動 |
| S02 | マルチプレイ | ◎構造 / ？6人実績 | サーバー側詠唱・ネットワーク同期あり | 専用サーバー6人・負荷・再接続 |
| S03 | PvP | ○ | teamと関係設定で敵へ通常impactを許可 | 全効果・通常攻撃・召喚 |
| S04 | FF無効 | ○通常impact / ×厳密な全経路保証 | ALLYへの有害impactを事前拒否。残留DOT/召喚等は別経路 | 付随効果、発射後のチーム変更 |
| S05 | チーム判定 | △ | バニラteamを読める。チーム割当はコマンド | 無所属・観戦者・召喚主不在 |
| S06 | 味方限定支援 | ○通常支援 / ×回復召喚修正 | ALLY支援・HOSTILE支援拒否。LightwellのALLY索敵に問題候補 | 敵を回復しないこと、泉の対象 |
| S07 | スキル管理 | △ | 所持コンテナによる限定とサーバー所持確認 | 装備交換・取得物・詠唱途中の変更 |
| S08 | 装備管理 | △ | MOD itemとspell_containerをコマンド支給 | コンポーネントCodec・同期 |
| S09 | 死亡・復活 | △ / ？保存詳細 | ロール台帳から再支給・属性再設定する設計 | 死亡/再接続/復活の各保存挙動 |
| S10 | ダメージ調整 | ○ | skill JSONの係数、属性、条件補正 | 近接本体・防具・crit・チャネル |
| S11 | 回復量調整 | ○ | heal係数と回復属性 | overheal・haste・吸収との区別 |
| S12 | CD調整 | ○ | duration/haste/proportional/group | 共有CD・アイテムCD |
| S13 | 射程・範囲 | ○ | range/area/cloud/hitbox等 | 壁・地形・大きい当たり判定 |
| S14 | 基礎ステータス | △ | attribute/装備属性で個別設定 | HP更新・装備との加算・復活 |
| S15 | 被弾中断の個別制御 | × | 対象版schemaに専用プロパティなし | 専用MODのイベント連携 |
| S16 | 地形破壊の個別制御 | ×選択的破壊 / ○非破壊の設計 | 標準impactにブロック破壊actionなし | 自作破壊/保護/復元の統合 |
| S17 | 独自スキルJSON | ○ | datapackのspell registry・既存actionを利用 | ロード、クライアント表示、同期 |

## 4. 各要件の詳細調査

### S01：対象環境への対応

**評価：◎（宣言上）、動作は？。** 解析版すべてにMinecraft >=26.2、Fabric Loader >=0.19.3、Java >=25の要求がある。配布ページの26.2対応と合わせて判断する。`>=26.2`という広い条件を26.3等の動作保証に読み替えない。

実現方法は第1章の版を固定して両側の依存を揃えること。コマンドやJSON変更では依存不足を解消できない。`fabric.mod.json`とModrinth版別ページが根拠。現在のワールドへ入れる前に別のテスト用ディレクトリで専用サーバーと同じセットを検証する必要がある。今回はそのセットを導入していない。

### S02：Fabric専用サーバー・6人

**評価：◎（実装経路あり）、？（6人の正常動作）。** `FabricServerNetwork`に設定・技能データの接続時同期、サーバー側CastInteractorに詠唱開始/時間/対象距離の検証、registry同期がある。[network] [fabric] [cast]

クライアント側のキー入力・表示・アニメーションも必要で、サーバーだけにMODを入れる前提ではない。専用サーバーの`server.properties`には`max-players=6`、PvPは`gamerule minecraft:pvp true`を設定する案。26.2のGameRulesクラスにpvpのboolean登録を確認し、DedicatedServerPropertiesに旧pvp項目は見つからないため、古いserver.propertiesのpvp=true例を流用しない。[vanilla262]ただしMOD独自のPvPスイッチではなく、全戦闘経路をこの1項目で統制できる保証もない。

6人の同時チャネル・設置・召喚・死亡・再接続、遅延・パケット負荷、client-only依存の分離をT01/T02で確認する。サーバーを起動していないため「6人正常」を確定しない。

### S03：PvP対応

**評価：○。** `SpellImpacts.performImpact`はactionごとにintentを求め、`EntityRelations.actionAllowed`を通してから効果を実行する。プレイヤーを一律に除外する設計ではない。対象がattackableであること等の別条件もある。[impact] [intents]

敵へのDAMAGE、FIRE、STATUS_EFFECT、DISRUPT、VELOCITY等を定義できる。RoguesのShockとNetはJavaで行動阻害を登録しており、単なるツールチップ表現ではない。[rogue_effect]

実装例はS05のteam設定、S17の投射技能。実戦上は防具・無敵時間・抵抗・ノックバック耐性・状態付与の最大HP制限・death/respawn時点で結果が変わるため、スキル単位にテストする。

### S04：FFの無効化（重要）

**評価：○（通常のSpell Engine技能）、×（全経路を厳密に保証する場合の追加対策）。** 同チームかつfriendlyFire=falseならALLYになり、有害の単体・範囲をともに拒否する。DAMAGEだけを0にする方式ではなく、action実行前のreturnなので、同じ経路のFIREや有害STATUS_EFFECTも実行されない。近接技能本体もMelee側で関係判定後にplayer.attackする。[relations] [impact] [melee]

`apply_to_caster=true`は自分への強制適用で通常の関係判定を迂回する。CUSTOM handlerにもintentがあるが、handler内部で任意対象に効果を与えれば保証外になる。全MOD・バニラ・将来の自作コードに共通する万能FFフックではない。[schema] [intents]

#### 効果経路別のFF・支援判定

| 効果 | 静的確認 | 味方への付随効果も止まるか | 制約・検証 |
|---|---|---|---|
| Spell Engine近接技能 | ○：MeleeがHARMFULを判定後に通常攻撃 | 同経路の追加impactも個別判定 | 普通の左クリック攻撃・他戦闘MODは別に検証 |
| 通常バニラ近接 | △：バニラteam friendlyFireを利用 | エンチャント・他MODの派生作用は未保証 | Vanilla側の攻撃者がplayerかも重要 |
| 魔法投射 | ○：命中後の各impactで判定 | DAMAGE由来のKB、FIRE、悪性効果を事前拒否 | 味方に当たった弾が消える/反射/敵を遮る挙動は別問題 |
| バニラ矢・AFFECT_ARROW | ？全経路 | Spell impact部分と矢本体・エンチャントは分ける | player所有矢とmob所有矢をテスト |
| 範囲攻撃 | ○：AREAの有害判定 | 拒否対象へのダメージと付随効果は通常停止 | 既定FRIENDLYとALLYを混同しない |
| 継続ダメージ | ○付与時 / ？付与後 | status付与自体は判定。後続tickは別 | チーム変更後の残留、所有者死亡後の帰属 |
| ノックバック | ○通常DAMAGE / ○VELOCITYのintent | DAMAGE/VELOCITY前の拒否なら通常停止 | summon近接やvanilla爆発・物理押し合いは別 |
| 炎上 | ○FIRE付与 / ？後続burn | impactのigniteForSeconds以前に拒否 | 既に燃えている者・環境火災・チーム変更 |
| 毒・出血 | ○悪性status付与 / ？後続tick | 効果付与を拒否 | Bleedは各tickに所有者teamを再検証しない |
| 鈍足・拘束 | ○：effect.isBeneficialでintent分類 | HARMFULならDAMAGEなしでも拒否 | rootとstunの違い、独自effectのcategory誤登録 |
| 召喚物の攻撃 | ？完全保証 | 索敵はownerを使うがimpactの主体も確認が必要 | 下記の攻撃可能召喚体で特に注意 |
| 設置型魔法 | ○通常cloud impact / ？残留管理 | cloudのimpactsも通常関係判定 | 自作entity・所有者不在・ラウンド残留は別 |
| 回復 | ○ALLY許可、HOSTILE拒否 | 通常のHEALは敵に実行されない | Lightwellの索敵は例外問題あり |
| 防御バフ | ○標準のBENEFICIAL状態 | HELPFULとして敵へ拒否 | Barrierの独自保護もALLY/FRIENDLYを使用 |
| 攻撃力バフ | ○標準のBENEFICIAL状態 | HELPFULとして敵へ拒否 | 任意Java内の直接属性変更は別 |

根拠：[impact] [intents] [melee] [bleed] [summon] [mobcast] [summon_melee] [barrier]。

**召喚の具体的な懸念**：敵の索敵や範囲近接の候補はownerの関係を見る。一方`MobCastController.ownerAdjusted`がeffectiveCasterをownerに置き換えるのは `!entity.isAttackable()` の場合だけ。攻撃可能なFrost Elemental等がteam未所属のまま発射し、その投射体が味方へ当たる場合、召喚体自身を攻撃者として型別FRIENDLYへ落ちる可能性がある。`SummonedEntity`にteam継承overrideは見つからない。したがって「敵しか索敵しない→味方へ絶対当たらない」とは判定しない。これはコード経路からの懸念で、誤射を実測したわけではない。[summon] [mobcast]

**実装方針**：試合中はチーム固定、死者/観戦者の無所属化を安易に行わず、ラウンド境界で炎上・効果・召喚・cloudを確実に掃除する。厳密なFFにはownerを解決する共通関係判定と、持続効果の帰属・失効を専用MODで統一する。`team join red @e[...]`だけで誰の召喚かを正確に対応付ける処理ができたとは扱わない。

### S05：バニラteamで敵味方を管理

**評価：△。** vanilla TeamMatcherは両者がteam所属なら同盟判定を返す。別teamはHOSTILE、同teamでfriendlyFire=falseはALLY、同teamでtrueは`player_relation_to_teammates`（既定FRIENDLY）。どちらかが未所属なら型別関係へ進み、`minecraft:player`既定FRIENDLYになる。[relations] [serverconfig]

以下は将来のデータパック初期化関数例。**未実行**。チームの初回作成と試合ごとの加入処理は分け、既存teamがある場合のadd失敗は運用で処理する。

```mcfunction
team add stateful_red
team add stateful_blue
team modify stateful_red friendlyFire false
team modify stateful_blue friendlyFire false
team join stateful_red @a[tag=sf_red]
team join stateful_blue @a[tag=sf_blue]
```

同team味方へ単体有害・範囲有害とも不可、別teamへ双方可という静的結果。全員の所属、FF両チーム設定、開始前の観戦者隔離をT03で確認。FRIENDLYは「FFなしの味方」と同義ではない。

### S06：味方限定の回復・強化

**評価：○（通常HEAL/バフ）、×（LightwellのALLY索敵を維持したまま修正する場合）。** HELPFULはALLYへ許可、HOSTILEへ単体・範囲とも拒否。状態バフは効果のMobEffectCategory/beneficial判定を利用する。Holy Shock/Holy Beam等の攻撃・回復混在もaction単位で判定する。[relations] [intents] [paladin_effect]

設定例はS05のチーム。JSON例はS17の回復版変更。対象に自分を含むかは`target.area.include_caster`、捕捉失敗時の自己回復は`target.aim.use_caster_as_fallback`で指定する。

**Lightwellの要注意点 [B]**：`SummonedEntity.shouldHealTarget`は所有者と同ownerペットを例外許可し、それ以外を `getRelation(owner,candidate)==FRIENDLY` で判定する。FF無効の同teamはALLYなので、この候補に入らない。さらにteam未所属プレイヤーのFRIENDLYを候補に入れ得る。これは後段HEAL拒否とは別の**索敵段階**の問題。回復できないことを確定するには実機追跡が必要だが、要件充足を標準機能だけで保証できない。[summon]

代替は泉を採用せず、Circle of Healing/Flash Healなどの通常経路を使用。泉を採用するならALLYを含む明示的なowner-based索敵へ修正する。friendlyFire=trueにしてFRIENDLYへ落とす回避は、単体FFを再許可するため採用しない。

### S07：プレイヤーごとの使用可能スキル限定

**評価：△。** itemの`spell_engine:spell_container`と書・装備由来のsourceから使用候補を作り、サーバー`requestCast`でも`getFirstSourceOfSpell`がない技能を拒否する。単なるクライアントのボタン非表示ではない。[component] [container] [source] [cast]

チャンピオン装備は`access:"CONTAINED"`にすると、そのheld containerのspell_idsだけをactive候補にする分岐がある。`MAGIC`等は別sourceとの合成を行うため、競技では余分な書・装備・通常アイテムのfallbackを管理する。[source]

S08の支給例を利用し、死亡・ロール変更時に古い装備を回収する。ドロップ拾得・相手装備の横取り・別slotのパッシブ・コマンド権限・製作/学習が残れば競技ルールを破れる。装備台帳のロールを直接見て拒否する厳密認可は`CASTING_ATTEMPT`イベント等を使う独自MODが候補。詠唱開始後に同一item種のcomponentだけを差し替えるケースはT05で確認する。[events] [cast_tick]

### S08：専用武器・防具・技能のコマンド支給

**評価：△。** `SpellDataComponents`がpersistentなitem componentを登録し、そのCodecに`access`、`spell_ids`、`pool`、`slot`等がある。[component] [container]

以下は26.2のitem component構文を用いた**未実機検証例**。`stateful:ice_bolt`はS17のJSONを読み込んでから利用する。現在のMinecraftにはこの技能を追加していない。

```mcfunction
item replace entity @s weapon.mainhand with minecraft:stick[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:ice_bolt"]}] 1
item replace entity @s armor.chest with minecraft:iron_chestplate 1
give @s runes:frost_stone 64
```

`/give`は満杯時にドロップし得るため固定装備は`item replace`が管理しやすい。例のstickは実武器の攻撃属性・耐久等を備えた完成装備ではない。RPG SeriesのMOD itemも登録IDで支給可能だが、外部MOD連携専用装備は条件付き登録のため、実際のregistryを確認する。プレイヤーNBTを`data merge entity`で直接書き換える方法は使わない。

### S09：死亡・復活後の復元

**評価：△。保存の自動挙動は？。** item componentはpersistent、CDは`spell_engine_cooldowns`としてプレイヤーsaveへ書く。これを「死亡時も新しいplayerへ全部コピーされる」と解釈してはいけない。詠唱プロセスはplayer entity単位であり、死亡で中断される。[component] [player] [cooldown] [cast_tick]

実現方法はチャンピオンIDをscoreboardに保持し、復活完了後にロール別functionで装備・属性を冪等に再設定すること。CD方針も明示する。

```mcfunction
# 初期化で1回だけ
scoreboard objectives add sf_deaths deathCount
scoreboard objectives add sf_role dummy
# 以下は復活完了後の専用function内（@sが復活者であること）
function stateful:loadout/mage
function stateful:attributes/mage
spell_cooldown clear @s
```

復活検知そのものはこの断片に含めない。deathCount更新は死亡検知であり、復活完了通知ではない。データパック側にpending状態・復活確認を作るか、確実な通知を専用MODで橋渡しする。`gamerule minecraft:keep_inventory true`も選択肢だが、ロール替え・バフ・属性・CDの復元を代替しない。keep_inventoryは26.2のsnake_case名を使う。[vanilla]

試験では通常死亡、奈落、切断、再ログイン、サーバー再起動、keep_inventoryの両方を含める。装備の二重支給・属性の累積・回復前の最大HP・召喚残留が主な失敗点。

### S10：ダメージ調整

**評価：○。** `impacts[].action.damage.spell_power_coefficient`が主係数。`school`、`power_blend`、`target_modifiers`、min_power/max_power、距離/チャネル/充填補正が入る。MELEE本体は`deliver.melee.attacks[].damage_bonus`等を経てvanilla player.attackを使用し、追加impact係数だけで本体ダメージは決まらない。[schema] [impact] [params] [execution] [melee]

例：S17のJSONの係数を0.4→0.25に変更。基準式は `D=c×解決後power×crit/脆弱性×channel×distance×charge`、その後にゲーム側の防御等。`damage.knockback`は別に0を指定できる。高HPタンクに対する状態付与は`apply_limit`も別調整する。変更後はcritなし・装備固定から実測し、次にhaste/crit/防具を加える。

### S11：回復量調整

**評価：○。** `impacts[].action.heal.spell_power_coefficient`、`spell_power:healing`、混合powerとチャネル補正を利用。[schema] [impact]

```json
{"action":{"type":"HEAL","heal":{"spell_power_coefficient":0.6}}}
```

上記はimpacts配列内の要素例で、単独の完全技能JSONではない。回復は最大HPで切られ、チャネルHEALはhaste追加補正もある。吸収シールド・最大HP増加・防御回数はHEALと別。`SpellEvents.HEAL.amount`は処理へ渡す計算値で、実際に増えたHP量/overheal除外の統計と同じとは限らない。実回復の統計が必要なら前後HPを別に測る。[events]

### S12：クールダウン調整

**評価：○。** `cost.cooldown.duration`（秒）、`haste_affected`、`proportional`、`group`、`attempt_duration`、`hosting_item`がある。duration省略は0。スキルCDとは別にホストitem・書の追加CDもあり、全体`spell_item_cooldown_lock`等の設定も考慮。[schema] [params] [serverconfig]

```json
{"cooldown":{"duration":12.0,"haste_affected":false,"proportional":false,"hosting_item":false}}
```

これはcostの中の断片。競技初期はhaste_affected=falseで調整軸を減らす案。共有groupを使う場合は別技能と連動する。リセットの落とし穴はA03参照。CDを0にしても詠唱や攻撃アニメーション・消費・他の共有ロックがなくなるとは限らない。

### S13：射程・効果範囲調整

**評価：○。** `range`は対象検索や弾射程、`range_mechanic:"MELEE"`はプレイヤー近接距離との合算、`target.area`は水平/垂直倍率・角度、`area_impact.radius`は着弾範囲、cloud.volumeは設置範囲、近接attack.hitboxは形状。[schema] [params] [target] [projectile]

```json
{"radius":3.0,"area":{"distance_dropoff":"SQUARED"}}
```

これはarea_impactの断片。`range=16`でも転移距離はteleport.forward.distance等で別に決まる。追加のrange_add、entity scale、充填、許容距離の設定も影響。視覚効果の大きさと判定範囲を同一視しない。

### S14：チャンピオン別の基礎ステータス

**評価：△。** Minecraft attributeとSpell Power登録attributeに対してコマンドまたは装備componentで調整する。SpellPower.getSpellPower/getHasteが実属性を読み、Spell Engineの近接/health schoolは対応するMinecraft属性を使う。[power] [params]

```mcfunction
# @sがプレイヤー、ロール再適用時に毎回同じ値へ戻す例
attribute @s minecraft:max_health base set 40
attribute @s minecraft:armor base set 8
attribute @s minecraft:movement_speed base set 0.1
attribute @s spell_power:frost base set 6
attribute @s spell_power:healing base set 0
```

未実機検証。base値以外に装備やバフのmodifierが加わる。base変更と現在HPを40まで回復する処理は別。魔力baseを0にしても技能禁止にはならず、impactのmin_power既定1等があるため、使用可否はS07の認可で制御する。haste等の属性は内部で正規化されるため、表示値と割合を取り違えない。永久modifierを使うなら固定IDで削除・再追加し、復活やロール変更で重ねない。

### S15：被弾による詠唱中断を技能単位に指定

**評価：×。** 解析版Spell.Active.Castに被弾中断の個別booleanはない。サーバーtickの標準停止条件は死亡、主手item種変更、CD等で、被弾を単独条件にはしていない。`DISRUPT.item_usage_seconds`もvanillaアイテム使用を扱うため、Spell Engineの詠唱中断機構と同じではない。[schema] [cast_tick] [impact]

被弾で常に止まると仮定しない。スタンによる行動不能と、被弾を受けた現在のcastの取消しも分ける。専用MODで`CombatEvents.ENTITY_DAMAGE_TAKEN`を購読し、対象playerの現在processのspell IDがinterruptibleタグに含まれる時に`SpellCaster.Player.getInteractor().requestClear()`を呼ぶ案。現在processへのアクセスと実行thread、被弾量0・吸収・味方攻撃を条件にする。`cancelSpellCast()`はこの版ではClient側のinterfaceにあるため、server側Playerにそのメソッドがあるとは扱わない。[combat] [cast] [caster]

擬似コード（コンパイル未検証）：

```java
// DamageTaken listener内。キャスト可否/量/試合状態を先に検査する
if (victim instanceof ServerPlayer player && actualDamage > 0) {
    var caster = (SpellCaster.Player) player;
    var process = caster.getInteractor().process();
    if (process != null && isInterruptible(process.spell())) {
        caster.getInteractor().requestClear();
    }
}
```

`actualDamage`と`isInterruptible`は自作側の概念で、その名前のAPIがあるという意味ではない。requestClearはそのまま費用を精算する処理ではないため、中断時CD/消費をどう扱うかも定義する。チャンネルは既に配った効果を巻き戻せない。データパックの毎tick監視と装備取り外しで中断を模倣する案は、遅延・副作用があるため厳密要件の代替と評価しない。

### S16：地形破壊・保護・復元

**評価：○（通常impactを非破壊として使う設計）、×（要求された選択的破壊）。** 選択版のimpact action列挙にBLOCK_BREAK/EXPLOSION等はなく、実行分岐にも一般的なブロック破壊は見つからない。FIREはentity.igniteForSecondsで、地面の火ブロックを生成する処理ではない。Fireball/Meteorの爆発表現はブロック爆発と同義ではない。[schema] [impact] [projectile]

ただしSpellProjectileはsuper.onHitBlockを呼び、vanillaのblock.onProjectileHit経路へ進む。26.2 client jarでこの呼び出しとDecoratedPotBlockの破壊条件も確認した。標準4 jarのデータにimpact_projectilesタグへの追加は見つからず、魔法弾で壺を壊せると断定はしないが、標的・ベル等のblock相互作用や他packによるtag追加まで無作用と保証しない。通常矢の壺破壊等は`gamerule minecraft:projectiles_can_break_blocks false`という全体制御候補があり、技能単位の許可リストとは別。選択版vanillaのProjectile.mayBreakはimpact_projectiles所属とこのgameruleを検査する。[vanilla262]

| 確認事項 | 評価 | 実現方法・限界 |
|---|---|---|
| 技能ごとに破壊許可/禁止 | ×破壊追加 | 非破壊のままは可能。破壊属性をJSONに書くだけの標準機能はない。独自handler/投射体等へ実装 |
| 破壊可能block限定 | ×厳密 / △固定座標の演出 | 自作側がblock tag whitelist、block entity除外、量上限を検査。fill等のデータパックは固定位置の簡易ギミック用 |
| 特定エリア保護 | ×厳密 / △規定範囲function | region判定を自作破壊処理へ必ず通す。普遍的な保護APIを4 MODに確認できない |
| 爆発・延焼の副次破壊 | △全体制御 / ×技能単位 | vanilla gameruleは全体。独自爆発ならskill ID・原因・保護を保持して一元処理 |
| Structure/WorldEditによる復元 | △ | 組合せを妨げる根本構造は見つからないが、ブロック復元とentity/試合状態掃除は別 |

実現するならSpellHandlersのCUSTOM拡張を利用する。ただし`customImpact`はentityに対するimpact経路なので、**何もない壁・地面への着弾でも必ず呼ばれるブロック命中イベントではない**。customDelivery、独自投射体のonHitBlock、または明示的な着弾hookが必要。ブロックが壊れるMinecraft爆発を無検査で起こすのではなく、対象blockを列挙して保護・許可tagを通す設計が管理しやすい。[handlers] [projectile] [delivery]

延焼の全体抑制の将来設定例（未実行、技能単位ではない）：

```mcfunction
gamerule minecraft:fire_spread_radius_around_player 0
```

26.2では旧doFireTick名を使わない。[vanilla] ブロック火災を止めてもプレイヤー炎上ダメージを止めるコマンドではない。mob griefingや爆発別gameruleだけで独自破壊コードを制限できるとは限らない。

復元の順序案：試合停止→詠唱/継続投射/召喚/罠の停止と削除→プレイヤー退避→保存済みStructureまたはWorldEdit schematic等から復元→block entity/液体/隣接更新確認→チケット/ロール/装備/CD再初期化。`//undo`の履歴をラウンド復元の永続台帳として使わない。復元システム自体の実装・安全性は今回の4 MODだけから保証しない。

### S17：独自スキル定義

**評価：○（既存mechanic内）、×（新しい実行処理）。** 同期付きspell registryは`data/<namespace>/spell/<id>.json`を読む。新IDの追加や同IDの上書きをdatapackで行う。Gson経由のSpell schemaで、既存actionの組合せならJava不要。新actionやCUSTOM handlerの実体・未登録のentity/effectはJavaが必要。[registry] [fabric] [schema] [handlers]

例：`data/stateful/spell/ice_bolt.json`。完全な技能JSON例、**未ロード・未実機検証**。

```json
{
  "school": "spell_power:frost",
  "range": 20.0,
  "tier": 1,
  "active": {"cast": {"duration": 0.6}},
  "target": {"type": "AIM", "aim": {}},
  "deliver": {
    "type": "PROJECTILE",
    "projectile": {
      "launch_properties": {"velocity": 1.2},
      "projectile": {}
    }
  },
  "impacts": [
    {"action": {"type": "DAMAGE", "damage": {
      "spell_power_coefficient": 0.4, "knockback": 0.2
    }}},
    {"action": {"type": "STATUS_EFFECT", "status_effect": {
      "effect_id": "minecraft:slowness", "duration": 2.0, "amplifier": 0
    }}}
  ],
  "cost": {
    "durability": 0, "exhaust": 0.0,
    "cooldown": {"duration": 5.0, "haste_affected": false}
  }
}
```

回復投射にするならDAMAGE/悪性効果を削除しHEALへ差し替える。味方対象は通常HELPFUL判定に従う。cost.itemを省略すればルーン消費なし。ただし新しい表示名・アイコン等は別途resource packを用意する必要がある。data packとresource packを同一視しない。

対象registryはFabricのdynamic registryとして同期される。**既存世界での`/reload`だけで新技能/変更が即時反映するとは確認していない**。試験ではサーバー停止・再起動・クライアント再接続を基準にし、その後ホットリロードの対応範囲を確認する。[fabric] [registry]

## 5. Aランク要件の調査

| ID | 要件 | 評価 | 確認結果 |
|---|---|---|---|
| A01 | パッシブ定義 | ○ | type=PASSIVE、passive.triggersで既存イベントを利用 |
| A02 | コスト調整 | ○ルーン/耐久/空腹 / ×独自マナ連携 | costと全体設定はあるが標準mana残量は確認できない |
| A03 | CDリセット | ◎コマンド / △試合連携 | clear/resetあり。ただし共有groupとitem CDに注意 |
| A04 | 壁・遮蔽物 | ◎既存判定 / ×厳密な独自貫通規則 | raycast/衝突あり。pierceは壁貫通ではない |
| A05 | 場外移動制限 | △事後救済 / ×厳密な事前制約 | 安全な転移先探索はあるが競技エリアの定義はない |
| A06 | 状態異常調整 | ○ | duration/amplifier/cap/apply_limit、effects属性設定 |
| A07 | 外部イベント検知 | △castのadvancement / ×汎用連携 | Java eventsは豊富、hit/healのデータパック出力は未装備 |
| A08 | マナ等リソース取得変更 | ×標準マナ / △外部scoreboard | 4 MODに標準manaシステムを確認できない |

### A01：パッシブ

`Spell.type=PASSIVE`と`passive.triggers`があり、MELEE_IMPACT、SPELL_CAST、SPELL_IMPACT_ANY/SPECIFIC、DAMAGE_TAKEN等の既存イベントで起動できる。JSONの受動技能も装備sourceへ渡す必要がある。効果tickは対応実装のある状態効果だけ、ROLLはCombat Rollがある時だけで、任意イベント名を追加すれば動くわけではない。[schema] [passives] [source]

構造例（**断片**、完全技能定義ではない）：

```json
{"type":"PASSIVE","passive":{"triggers":[{"type":"MELEE_IMPACT","chance":1.0}]}}
```

同時proc・無限再帰・発動回数は実機検証。自作の被弾中断ポリシーをこの断片だけで実装できるとは判定しない。

### A02：ルーン・耐久・空腹コスト

`cost.item.id/amount/consume`、`cost.durability`、`cost.exhaust`がある。全体設定は`spell_cost_item_allowed`、`spell_cost_durability_allowed`、`spell_cost_exhaust_multiplier`等。[schema] [cost] [ammo] [serverconfig]

```json
{"item":{"id":"runes:frost_stone","amount":2,"consume":true},"durability":0,"exhaust":0.0}
```

costオブジェクト例。成功したcastの費用処理が中心で、チャネルの各弾で必ず2個ずつ消費という意味ではない。Creativeやammo互換、複数発、stash triggerの費用発生は別途確認する。標準manaを示すcost.manaは選択版schemaにない。

### A03：CDのリセット

登録コマンド：[command]。以下は未実行のfunction例。

```mcfunction
# 1技能：selector引数が単一playerなのでexecute asで1人ずつ
execute as @a[tag=sf_player] run spell_cooldown reset @s wizards:frost_nova
# 全技能：複数playerに対応
spell_cooldown clear @a[tag=sf_player]
```

**共有groupの注意 [B/S]**：set時は技能IDと`group:<group名>`の両方にentryを入れるが、reset(spellId)は指定IDだけremoveする。個別reset後もgroup entryが残り得る。round resetにはclearが適する。[cooldown]

さらにclearはSpellCooldownManagerのmapを消す処理であり、vanilla item cooldownや書の追加ロックも消すとは確認できない。競技用技能の`cost.cooldown.hosting_item=false`等で設計を簡単にするか、独自MODでitem CDも明示的に消す。物理的に別itemを支給し直せば必ずCDが消えるとは扱わない。[schema] [serverconfig]

### A04：壁・遮蔽物と貫通

TargetHelperは通常の対象検索にblock raycastを使い、SpellProjectile.onHitBlockは反射処理または着弾impact後にdiscardする。`projectile.perks.pierce`はentity貫通であり「壁を透過する」のスイッチではない。cloud/area/beam等の判定は一つの共通壁設定だけで決まらない。[target] [projectile] [schema]

**競技上の注意**：client-resolvedな対象スナップショットについて、サーバー`resolveTargets`は距離とentity存在を検査するが、その分岐に全対象のLoS再raycastはない。正規クライアントの遮蔽処理と、改変クライアントに対するサーバー側保証は区別する。サーバーで壁越し指定を必ず拒否したいなら対象受理側の追加検証が候補。[cast]

ガラス、葉、半ブロック、ドア、狭い隙間、大きなentity hitbox、貫通・反射・遅延弾をT09で試す。スキルごとの自由なwall whitelistは確認できない。

### A05：場外への転移・ダッシュ制限

前方転移には`teleport.forward.distance`、`minimum_distance`、clearanceと安全地点探索があり、背後転移は対象背後位置を求める。しかしSTATEFULの競技領域・スポーン保護領域と照合する標準region設定はない。momentumで移動する近接技能も別経路。[schema] [impact] [target]

データパックが場外座標を毎tick判定して戻す救済は可能だが、1tickでも場外に出ない、壁の向こうへ移動しない、移動中に占有判定をしない、といった原子的な保証にはならない。厳密にはcast/teleport/momentum適用前に領域を検査・clampまたは拒否する独自MODが必要。worldborderだけで全種の転移先が制限されると仮定しない。

### A06：状態異常の強度・時間

`duration`（秒）、`amplifier`（0始まり）、`amplifier_cap`、power比例、SET/ADD/REMOVE、`refresh_duration`、`apply_limit`がある。apply_limitは対象の**最大HP**と比較。効果固有の属性補正は各MODのeffects設定/Java登録で変わる。[schema] [impact] [rogue_effect] [paladin_effect] [wizard_effect]

```json
{"effect_id":"rogues:net_trap","duration":1.2,"amplifier":0}
```

status_effect内の例。Netのrootは移動・ジャンプ拘束で、Shock/Judgementのstunのように攻撃・詠唱も止める状態とは異なる。被弾解除・段階消費・無効タグも実装に依存する。CC連続耐性は標準設定として確認できず、必要なら独自実装。

### A07：発動・命中・回復イベントの外部検知

Java：`SpellEvents.CASTING_ATTEMPT`（PRE/POST）、`SPELL_CAST`、`HEAL`、`COST_CONSUME`、`PROJECTILE_SHOOT/FALL`、CombatEvents、SpellTriggersがある。POST等の名称だけで成功後・実回復量を意味すると判断しない。[events] [combat] [passives]

データパック：`spell_engine:spell_cast` advancement triggerはspellの文字列パターン条件が使える。`SpellEngineMod`がSPELL_CAST eventからcriteriaを発火する。[criteria] [mod]

例：`data/stateful/advancement/events/cast_ice.json`（未実機検証）。

```json
{
  "criteria": {
    "cast": {
      "trigger":"spell_engine:spell_cast",
      "conditions":{"spell":"stateful:ice_bolt"}
    }
  },
  "rewards":{"function":"stateful:events/cast_ice"}
}
```

`data/stateful/function/events/cast_ice.mcfunction`の例：

```mcfunction
scoreboard players add @s sf_casts 1
advancement revoke @s only stateful:events/cast_ice
```

`sf_casts` objectiveを事前に作る。これはキー押下の通知ではなく成功したcastイベント経路で、毎チャネルtickの通知でもない。reward functionだけでは対象entity・命中座標・実ダメージ・実回復量は渡らない。今回、専用の命中/回復advancement criteriaは確認できない。統計・チケットの厳密なキル帰属等はJavaからscoreboard/storage/functionへ渡すbridgeが必要。

### A08：マナなどのリソース取得・変更

標準manaプール・cost.mana・mana専用コマンドを確認できないため、搭載済みとして評価しない。ルーン残数は普通のinventory、耐久はitem、空腹はMinecraftの仕組みであり、これらをmanaという別プールと呼び替えない。[schema] [cost]

独自mana案としてscoreboardを使うこと自体は可能：

```mcfunction
scoreboard objectives add sf_mana dummy
scoreboard players set @s sf_mana 100
scoreboard players remove @s sf_mana 10
```

ただしこのコマンドだけでは詠唱の前に残量を確実に検査し、成功時だけ原子的に支払う機構と同期UIは完成しない。`CASTING_ATTEMPT`で拒否、費用確定時に引き落とすbridgeと、必要ならclient HUDを自作する。既存の別mana MODを採用する場合は、そのMODの26.2版・API・互換性を別調査する必要がある。

## 6. 実現困難な要件と代替案

| 要件・問題 | 推奨代替案 | 失うもの/残る作業 |
|---|---|---|
| S15技能別被弾中断 | 初期PoCは被弾中断なし。後にinterruptible spell tagとJava被弾listenerを追加 | 厳密要件の達成は開発後 |
| S16選択的地形破壊 | 初期PoCは非破壊。後に専用break mechanicを追加 | 攻城の破壊戦略は後段で評価 |
| LightwellのALLY索敵 | 直接/範囲HEALへ置換 | 自動回復砲台型の技能を一旦除外 |
| 攻撃可能召喚体のFF | 召喚技能を初期候補から外す、またはowner/team伝播を修正 | 召喚の戦術性と負荷評価を後回し |
| 残留DOTの厳密帰属 | チーム固定・round boundaryで効果掃除。完全保証は所有者付きDOTへ置換 | 途中のteam変更や切断復帰まで一貫保証するには開発 |
| 独自mana | 初期はルーン不使用・CDのみ | mana管理/UIの開発を省ける |
| 厳密な場外転移拒否 | 遮蔽・移動距離を制限したマップ＋事後救済 | pre-moveの競技領域保証は別実装 |
| イベント駆動の細かい統計 | cast数はadvancement、hit/heal等はbridge | データパック単独では対象/実値不足 |

「無敵を常時付ける」「味方関係をFRIENDLYへ変える」等でFFを解決しようとすると、敵の攻撃や味方支援まで壊す。ALLY/HOSTILEを維持して効果経路を直す方針が適切。

## 7. 必要となる独自開発の範囲

### データパックで担当する部分

- 試合フェーズ・残り時間・チケット・勝敗・拠点占有。
- team割当・role台帳・固定装備支給・属性適用・死亡/復活functionの進行。
- spell JSON・競技用係数・コスト/CD・許可技能コンテナ・cast advancement。
- ラウンド終了時の掃除手順と、別途のStructure/WorldEdit地形復元の呼び出し。

### 専用Fabric MOD（仮称STATEFUL Bridge）が担当する部分

| モジュール | 入力・拡張点 | 出力/責務 | 必要性 |
|---|---|---|---|
| ChampionPolicy | CASTING_ATTEMPT、role台帳、試合状態 | 所持だけでなくロール/生存/試合フェーズで詠唱を認可 | 厳密な技能管理を求めるなら推奨 |
| InterruptPolicy | CombatEvents damage、現在cast | タグ指定技能だけ中断、CD/消費ポリシー | S15達成に必要 |
| TeamCombatPolicy | actor/owner/target、impact・召喚・DOT | ownerに基づくFF/支援の一貫性、Lightwell修正 | 召喚/DOTを含む厳密S04/S06に必要 |
| SiegeTerrain | custom delivery/entity/着弾hook、block tag、region | 破壊量上限・保護・ドロップ・復元情報 | 選択的S16に必要 |
| ArenaMovement | 転移先・momentum・region | 事前の場外拒否/調整 | 厳密A05に必要 |
| MatchEvents | cast/impact/heal/death/respawn | scoreboard/storage/function向け安全なbridge | 実値統計・確実な復活通知に必要 |
| ResourcePolicy | 詠唱前検査・費用確定 | mana等の取引、同期UI | mana採用時だけ |

これらは本調査で作成したMODではなく、開発範囲の提案。Spell Engineの公式public APIだけで完結しない修正、たとえばprivate召喚索敵やblock命中のhookにはMixin/上流修正/独自entityが必要になる可能性がある。内部クラスへ依存する部分はバージョン固定と回帰試験を行う。

権限・threadにも注意：ゲーム状態の変更はサーバー側の適切なthreadで行い、ネットワーク入力をそのまま任意コマンドへ渡さない。チケットを減らす責務をデータパックとbridgeの両方に重複させない。

## 8. 実機テスト項目

**以下は未実施のテスト計画。** 本番ワールドではなく、専用のコピー・テスト用インスタンスで実施する。最初は属性/装備/crit/hasteを固定し、赤2人・青2人・無所属1人・観戦者1人で関係の境界を調べ、その後3vs3にする。

| ID | 対象 | 手順・観測 | 合格条件 |
|---|---|---|---|
| T01 | S01/S02 | Java25、Loader0.19.3、固定jar/全依存でclientとdedicatedを起動。WorldEdit有無を別試験 | registry/mixin/dependencyエラーなし、全員接続 |
| T02 | S02 | 6人同時チャネル/投射/範囲/死亡を継続。次に最大想定召喚・cloud | tick時間・FPS・通信・メモリに許容限度を事前設定し超えない |
| T03 | S03-S06 | 同team FF=false/true、別team、未所属、観戦者で全技能分類を試す | 所定の関係表どおり。ALLYのHP・effect・velocityを別々に記録 |
| T04 | S04/S06 | 誤射、味方を盾にした投射、爆風端、重なるcloud、敵へのHEAL/buff | 味方の有害効果0、敵の支援0。弾の消滅・遮蔽はルールどおり |
| T05 | S07/S08 | CONTAINED支給、別item/書/防具、ドロップ拾得、ロール変更、同種item component変更中の詠唱 | 未許可技能がserverでも拒否、余分なpassiveが発動しない |
| T06 | S09/S14 | 死亡/奈落/復活/切断/再接続/再起動を反復。属性を数値取得 | 二重支給・累積属性なし、最大/現在HP・CD・roleが設計どおり |
| T07 | S10-S13 | 同一ターゲットへ係数/防具/crit/haste/チャネル回数/範囲を1要因ずつ変える | raw係数と最終HPを区別した期待値に一致 |
| T08 | S15 | 詠唱/チャネル/chargeを被弾、吸収、0ダメージ、味方攻撃で試す | interruptibleだけ中断、配信済み効果と費用が定義どおり |
| T09 | A04/A05 | ガラス/葉/半ブロック/壁/階段、反射、貫通、背後転移、境界へのdash | 壁・場外ルールに違反しない。server側の改変入力も別試験 |
| T10 | S04/S06召喚 | Frost Elementalの弾を味方が横切る。所有者死亡/不在/team変更。Lightwellの負傷ALLY | 誤射なし・敵回復なし・必要な味方へ回復。コード懸念を解消 |
| T11 | DOT | 敵へ炎上/毒/出血後にteam変更・owner死亡・round終了 | 失効とキル帰属がルールどおり、味方への残留ダメージなし |
| T12 | A03 | 個別reset、共有groupの別技能、clear、書/ホストitem CD | UIとserverの残CDが一致。round reset後にロック残りなし |
| T13 | S16 | 保護block、許可tag、block entity、液体、延焼、爆発、保護領域境界 | 禁止block破壊0、負荷上限、保存/復元の再現性 |
| T14 | A07/A08 | advancementの繰返し、チャネル途中終了、失敗cast、overheal、mana不足/同tick発動 | 二重減算/通知なし、実値とイベントpayloadの区別が正しい |
| T15 | S17 | 新skill/同ID上書き、再起動/再接続、次にreload挙動を調査 | 全員同じ定義・表示、unknown ID/crashなし |
| T16 | 試合全体 | 試合終了直前の投射/召喚/回復、0チケット同時、復元中の再参加 | 終了後のチケット/地形変更なし、次roundが完全初期化 |

### FFテストで別々に記録する値

HP差だけでは不十分。現在HP/吸収/最大HP、active effectsと残り時間、速度ベクトル・位置、fire ticks、攻撃/詠唱/盾の可否、item CD、召喚owner/team、damage sourceとkill creditを確認する。味方へDAMAGEが0でもFIREや拘束が残れば不合格。

## 9. MOD採用可否の総合評価

**採用方針：Spell Engineを戦闘実行基盤としてPoC採用する価値はある。ただしS要件を全件満たす完成基盤としての採用は保留。**

技能のデータ駆動・コンテナ・プレイヤー別制限・属性・同期があり、これらを一から作る作業を減らせる。4ロールや三すくみは公式に競技用バランスが保証されたものではなく、装備/HP/係数/CD/技能数を固定してSTATEFUL側で調整する。

推奨する段階：

1. **非破壊・召喚なしPoC**：標準impactを通る攻撃/回復/拘束を少数採用。team、CONTAINED装備、復活、チケット連携を検証。
2. **必須の独自制御**：技能別被弾中断、owner-aware FF、競技状態の認可、死亡/復活bridgeを実装・検証。
3. **攻城拡張**：許可block/保護region/復元を持つ地形破壊を追加。召喚はALLY回復・誤射問題を解消してから採用。

もし「独自Fabric MODは作らず、データパックだけでS15/S16/全経路FFを厳密達成」が絶対条件なら、**今回の対象版だけでは要件不適合**と判断する。逆に小規模なbridge開発を許容するなら、条件付きで採用可能。最終Go/No-GoはT01、T03/T04、T08、T10/T11、T13の結果で決める。

## 10. 参考資料

以下は固定リリースcommitへのリンク。リンク名のクラス/関数と、実際の呼び出し経路を併せて確認した。現在のGitHub最新版の挙動へ自動的に読み替えない。

- [schema] — `SpellEngine / common/src/main/java/net/spell_engine/api/spell/Spell.java:24`。
- [relations] — `SpellEngine / common/src/main/java/net/spell_engine/internals/target/EntityRelations.java:31`。
- [intents] — `SpellEngine / common/src/main/java/net/spell_engine/internals/target/SpellIntents.java:41`。
- [impact] — `SpellEngine / common/src/main/java/net/spell_engine/internals/impact/SpellImpacts.java:276`。
- [cast] — `SpellEngine / common/src/main/java/net/spell_engine/internals/casting/SpellCastInteractor.java:293`。
- [cast_tick] — `SpellEngine / common/src/main/java/net/spell_engine/internals/casting/SpellCastInteractor.java:234`。
- [params] — `SpellEngine / common/src/main/java/net/spell_engine/internals/SpellParameters.java:53`。
- [execution] — `SpellEngine / common/src/main/java/net/spell_engine/internals/SpellExecution.java:220`。
- [container] — `SpellEngine / common/src/main/java/net/spell_engine/api/spell/container/SpellContainer.java:11`。
- [component] — `SpellEngine / common/src/main/java/net/spell_engine/api/spell/SpellDataComponents.java:14`。
- [source] — `SpellEngine / common/src/main/java/net/spell_engine/internals/container/SpellContainerSource.java:314`。
- [command] — `SpellEngine / common/src/main/java/net/spell_engine/misc/SpellEngineCommands.java:18`。
- [cooldown] — `SpellEngine / common/src/main/java/net/spell_engine/internals/cost/SpellCooldownManager.java:40`。
- [events] — `SpellEngine / common/src/main/java/net/spell_engine/api/spell/event/SpellEvents.java:19`。
- [combat] — `SpellEngine / common/src/main/java/net/spell_engine/api/event/CombatEvents.java:29`。
- [handlers] — `SpellEngine / common/src/main/java/net/spell_engine/api/spell/event/SpellHandlers.java:19`。
- [registry] — `SpellEngine / common/src/main/java/net/spell_engine/api/spell/registry/SpellRegistry.java:30`。
- [serverconfig] — `SpellEngine / common/src/main/java/net/spell_engine/config/ServerConfig.java:11`。
- [melee] — `SpellEngine / common/src/main/java/net/spell_engine/internals/delivery/melee/Melee.java:369`。
- [summon] — `SpellEngine / common/src/main/java/net/spell_engine/entity/SummonedEntity.java:673`。
- [mobcast] — `SpellEngine / common/src/main/java/net/spell_engine/internals/casting/MobCastController.java:265`。
- [summon_melee] — `SpellEngine / common/src/main/java/net/spell_engine/entity/goal/DynamicMeleeAttackGoal.java:227`。
- [projectile] — `SpellEngine / common/src/main/java/net/spell_engine/entity/SpellProjectile.java:779`。
- [target] — `SpellEngine / common/src/main/java/net/spell_engine/utils/TargetHelper.java:48`。
- [cost] — `SpellEngine / common/src/main/java/net/spell_engine/internals/cost/SpellCost.java:21`。
- [ammo] — `SpellEngine / common/src/main/java/net/spell_engine/internals/cost/Ammo.java:26`。
- [criteria] — `SpellEngine / common/src/main/java/net/spell_engine/misc/criteria/SpellCastCriteria.java:33`。
- [mod] — `SpellEngine / common/src/main/java/net/spell_engine/SpellEngineMod.java:94`。
- [bleed] — `SpellEngine / common/src/main/java/net/spell_engine/api/effect/BleedStatusEffect.java:39`。
- [player] — `SpellEngine / common/src/main/java/net/spell_engine/mixin/entity/PlayerEntityMixin.java:34`。
- [passives] — `SpellEngine / common/src/main/java/net/spell_engine/internals/SpellTriggers.java:110`。
- [delivery] — `SpellEngine / common/src/main/java/net/spell_engine/internals/delivery/SpellDelivery.java:286`。
- [weakness] — `SpellEngine / common/src/main/java/net/spell_engine/api/spell/Spell.java:611`。
- [arrow] — `SpellEngine / common/src/main/java/net/spell_engine/internals/delivery/arrow/ArrowHelper.java:1`。
- [fabric] — `SpellEngine / fabric/src/main/java/net/spell_engine/fabric/PlatformImpl.java:78`。
- [network] — `SpellEngine / fabric/src/main/java/net/spell_engine/fabric/network/FabricServerNetwork.java:21`。
- [rogue_effect] — `Rogues / common/src/main/java/net/rogues/effect/RogueEffects.java:17`。
- [paladin_effect] — `Paladins / common/src/main/java/net/paladins/effect/PaladinEffects.java:18`。
- [barrier] — `Paladins / common/src/main/java/net/paladins/entity/BarrierEntity.java:240`。
- [wizard_effect] — `Wizards / common/src/main/java/net/wizards/effect/WizardsEffects.java:20`。
- [caster] — `SpellEngine / common/src/main/java/net/spell_engine/internals/casting/SpellCaster.java:59`。
- [power] — `SpellPower 1.6.1+26.2-fabric / common/src/main/java/net/spell_power/api/SpellPower.java`。
- [vanilla] — `Mojang公式：gameruleのレジストリ化・snake_case・fire_spread_radius_around_player。26.2の実体でも対象キーを確認`。
- [vanilla262] — `Minecraft 26.2公式client jar / net.minecraft.world.level.gamerules.GameRules、net.minecraft.server.dedicated.DedicatedServerProperties（読取専用javap確認）`。

### 配布・公式文書

- [Spell Engine公式Wiki](https://github.com/ZsoltMolnarrr/SpellEngine/wiki)：確認したが、移行ガイド中心で対象版全schemaの仕様書ではない。根拠が足りない部分をWikiの一般説明で補わず、選択版jarと固定ソースを優先。
- [Spell Engine公式配布](https://modrinth.com/mod/spell-engine)
- [Wizards公式配布](https://modrinth.com/mod/wizards)
- [Rogues & Warriors公式配布](https://modrinth.com/mod/rogues-and-warriors)
- [Paladins & Priests公式配布](https://modrinth.com/mod/paladins-and-priests)

### 取得jarの再現情報

- `spell_engine-fabric-1.10.9+26.2.jar` — [primary配布URL](https://cdn.modrinth.com/data/XvoWJaA2/versions/QBsRwj9A/spell_engine-fabric-1.10.9%2B26.2.jar)、公開SHA-512と実体を照合：`9210a8348b89cbb999d81aa96b1bafaacc287dc5a820ce75d9a33a162bf9ed0f7ddc5a408ce11147f6dfdc6f4ede46f9a027c43bc44fccb8e3d61db862a48f92`。
- `wizards-fabric-3.1.3.003+26.2.jar` — [primary配布URL](https://cdn.modrinth.com/data/NkGaQMDA/versions/P9kBKtsV/wizards-fabric-3.1.3.003%2B26.2.jar)、公開SHA-512と実体を照合：`8e4dc5d383b032ee5487e774203e1c9030ee7e8ed2cf3ded12db76abf291862aa97f40c170975a78e7ca516a541dee51b15e9559273012483ee1b5a1d0498d5f`。
- `rogues-fabric-3.1.3.003+26.2.jar` — [primary配布URL](https://cdn.modrinth.com/data/3MKqoGuP/versions/rlNs4IpI/rogues-fabric-3.1.3.003%2B26.2.jar)、公開SHA-512と実体を照合：`e4fb7e9db8d0c31a5e50d5f0401b13d7c3ec4f203f512f68fbf8bbe262dcd9b2736203239dc6c07f50cc3ff30659bad80699323c5b7358f396742a7438d2339f`。
- `paladins-fabric-3.1.3.003+26.2.jar` — [primary配布URL](https://cdn.modrinth.com/data/FxXkHaLe/versions/efOiZaIv/paladins-fabric-3.1.3.003%2B26.2.jar)、公開SHA-512と実体を照合：`237dc9e2cbcb28c4a1b02a73a14afd5b062ec23dce486b18d3f391d3cbc2cc9e760cff226efef1a267b6cc5f4b2c1ced3276c3912a1bd3e8d78e36eb540f8dca`。

### ローカル証跡

- `work/stateful-skills/<project>-selected.json`：Modrinth選択versionメタデータ。
- `work/stateful-skills/*.jar`：調査用jar（Minecraftのmodsフォルダには置いていない）。
- `work/stateful-skills/<project>/data/...`、`fabric.mod.json`：展開データ。
- `work/stateful-skills/src-*/`：固定タグの公式ソース。
- `work/stateful-requirements/*.javap`：今回追加した選択クラスのbytecode出力、26.2のvanilla GameRules/ServerProperties/Projectile/DecoratedPot確認。
- 構文例はすべて未実行。JSON例の文法・参照プロパティは点検したが、datapackのpack metadata/配布・完全なロード/ゲーム内command parserは未検証。

[schema]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/Spell.java#L24
[relations]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/target/EntityRelations.java#L31
[intents]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/target/SpellIntents.java#L41
[impact]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/impact/SpellImpacts.java#L276
[cast]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/casting/SpellCastInteractor.java#L293
[cast_tick]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/casting/SpellCastInteractor.java#L234
[params]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/SpellParameters.java#L53
[execution]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/SpellExecution.java#L220
[container]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/container/SpellContainer.java#L11
[component]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/SpellDataComponents.java#L14
[source]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/container/SpellContainerSource.java#L314
[command]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/misc/SpellEngineCommands.java#L18
[cooldown]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/cost/SpellCooldownManager.java#L40
[events]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/event/SpellEvents.java#L19
[combat]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/event/CombatEvents.java#L29
[handlers]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/event/SpellHandlers.java#L19
[registry]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/registry/SpellRegistry.java#L30
[serverconfig]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/config/ServerConfig.java#L11
[melee]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/delivery/melee/Melee.java#L369
[summon]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/entity/SummonedEntity.java#L673
[mobcast]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/casting/MobCastController.java#L265
[summon_melee]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/entity/goal/DynamicMeleeAttackGoal.java#L227
[projectile]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/entity/SpellProjectile.java#L779
[target]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/utils/TargetHelper.java#L48
[cost]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/cost/SpellCost.java#L21
[ammo]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/cost/Ammo.java#L26
[criteria]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/misc/criteria/SpellCastCriteria.java#L33
[mod]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/SpellEngineMod.java#L94
[bleed]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/effect/BleedStatusEffect.java#L39
[player]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/mixin/entity/PlayerEntityMixin.java#L34
[passives]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/SpellTriggers.java#L110
[delivery]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/delivery/SpellDelivery.java#L286
[weakness]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/api/spell/Spell.java#L611
[arrow]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/delivery/arrow/ArrowHelper.java#L1
[fabric]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/fabric/src/main/java/net/spell_engine/fabric/PlatformImpl.java#L78
[network]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/fabric/src/main/java/net/spell_engine/fabric/network/FabricServerNetwork.java#L21
[rogue_effect]: https://github.com/ZsoltMolnarrr/Rogues/blob/04a56dbb00c81899341780549ef6513458950216/common/src/main/java/net/rogues/effect/RogueEffects.java#L17
[paladin_effect]: https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/java/net/paladins/effect/PaladinEffects.java#L18
[barrier]: https://github.com/ZsoltMolnarrr/Paladins/blob/f2a63f659556417dc099576c61e3ee808cf022ca/common/src/main/java/net/paladins/entity/BarrierEntity.java#L240
[wizard_effect]: https://github.com/ZsoltMolnarrr/Wizards/blob/92265e6a66f16fba1aa301484d38f994542f541f/common/src/main/java/net/wizards/effect/WizardsEffects.java#L20
[caster]: https://github.com/ZsoltMolnarrr/SpellEngine/blob/d3cba71b726c6fcfb129969f7eeb679faa5ee8ed/common/src/main/java/net/spell_engine/internals/casting/SpellCaster.java#L59
[power]: https://github.com/ZsoltMolnarrr/SpellPower/blob/0c0abd791be50277e2291288b4e3172a900b0607/common/src/main/java/net/spell_power/api/SpellPower.java
[vanilla]: https://www.minecraft.net/en-us/article/minecraft-java-edition-1-21-11
[vanilla262]: https://piston-data.mojang.com/v1/objects/2dc72797acbc1b63fc16a11c4ac393605f453754/client.jar
