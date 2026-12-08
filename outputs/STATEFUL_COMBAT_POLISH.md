# STATEFUL 戦闘改善：通常攻撃とスキルの役割分担

2026-11-28。Minecraft 26.2 / Fabric Loader 0.19.3 / Spell Engine 1.10.9+26.2 / RPG Series 3.1.3.003+26.2。

通常攻撃の数値を維持し、スキルに貫通・接近・陣地防御の役割を追加した。既存の統合パック `stateful_basic_attacks` と補助MOD `stateful-basic-guard 0.2.0+26.2` を使用。第三者MODのjarは変更しない。Phase 0〜3のfunctionを維持し、チャンピオン専用ID・スロット・CDキーも維持する。Phase 4は本環境に実装資料が見つかっていない。

## 変更した6項目

|項目|内容|
|---|---|
|メイジ・スロット2|魔力貫通砲。1.2秒溜めて離す。最大3体を貫通、壁・床に当たった時だけ半径2.5の小範囲攻撃。追尾・地形破壊なし|
|アサシン・スロット2|影襲。射程12の敵の背後へ移動。通常攻撃や6連撃ウルトの布石。直接ダメージなし、CD10秒|
|タンク・スロット4|護陣。8秒の設置型バリア。味方を防護して敵を押し出す。CD18秒|
|サポートの対象表示|回復が成立した相手へ緑の粒子線・足元の輪・音。防護付与には金の線と輪|
|大技の予備動作|アサシンのウルトに0.6秒詠唱。アサシン・タンク・サポートのウルト、護陣、貫通砲に色付きの詠唱円。開始音も追加|
|命中・防御の手応え|通常命中と6HP以上の命中で音・粒子を区別。実際の防護消費・魔法免疫によるブロックに金の輪と防御音|

メイジの12連メテオ、危険円、ダメージ係数2.0はそのまま。通常攻撃4種と従来の他スキルも維持。

## 操作

同じテストワールド `STATEFUL_BASIC_ATTACKS_20261127` を使用する。原本statefulは使わない。

```mcfunction
/function stateful:champion/test/enter
/trigger sf2_pick set 2
/function stateful:champion/test/targets
```

既に試験モードならenterは不要。職番号は1=アサシン、2=メイジ、3=タンク、4=サポート。再選択して新しいアイテム説明を支給する。同じ職の再選択で更新されない場合は `/function stateful:champion/test/resupply`。

- メイジ：スロット2を持つ→右クリックを1.2秒長押し→離して撃つ。25%未満の充填は不発。貫通用に敵を縦に並べる。壁着弾の近くにも敵を置く。
- アサシン：スロット2で敵を狙って長押し。背後へ移動してからスロット1・5へ切り替える。
- タンク：スロット4を長押し。味方を陣内へ入れ、敵の押出しと攻撃の防護を確認する。
- サポート：`/function stateful:champion/test/targets_hurt` で味方BOTを負傷させ、スロット3で回復、4で防護。緑／金の対象目印を見る。
- CDを試験用に解除する場合は `/function stateful:champion/test/cooldown`。試合中の通常操作では解除しない。

スロット1は従来の通常攻撃、2〜5はスキル。通常攻撃は試験モードでクリエイティブにした場合も許可するよう修正。実際の試合では従来どおり観戦・復活待機・クリエイティブからの通常攻撃を許可しない。

## メイジの設定

`data/stateful/spell/champion/mage/bolt.json`：

- `active.cast.type=CHARGE`、`duration=1.2`、`haste_affected=false`、移動速度係数0.8。
- `charge.min_release_ratio=0.25`、`output_scaling=0.7`、`curve=EASE_IN_QUAD`。
- 直撃ダメージ `1.4 × P(arcane) × (0.3 + 0.7×充填率²)`。防御・会心前。基礎P=6なら満充填8.4HP。
- `range=24`、満充填時 `bonus.range_add=6`。弾速2.2、`pierce=2`で最大3体、追尾0。
- 直撃KB0.2、CD6秒。アイテム・耐久・空腹コストなし。
- `charge.bonus.projectile_scale_multiply=0.8` で充填に応じて弾も大きくなる。

壁着弾は `combat/arcane_burst.json`。半径2.5、距離減衰SQUARED、係数0.55×P×充填倍率、KB0.3。補助MODの `ProjectileBlockMixin` が対象IDの弾の `onHitBlock` だけを検出し、native `SpellImpacts.lookupAndPerformAreaImpact` を呼ぶ。敵味方判定もnative APIを経由する。エンティティへの直撃では小爆発しない。爆発エンティティやブロック破壊命令は使わない。

## アサシン・タンク・演出

影襲は公式 `rogues:shadow_step` のTELEPORT/BEHIND_TARGETを再利用。HARMFUL指定で味方を対象外にする。元スキルの付加状態効果はコピーせず、移動と煙・音だけ使用する。既存の前方移動スキルは残す。

護陣は公式 `paladins:barrier` のSpawnを再利用。range4からnative幅8×高さ4のAABBを使う。見た目の円と厳密な円形範囲は同一ではない。味方の防護対象は `#paladins:barrier_protects`（`#minecraft:is_player_attack`、`#minecraft:is_explosion`、`#c:is_magic`）であり、全種類の環境ダメージを止める完全無敵ではない。`#c:is_magic` はSpell Powerの学校ダメージを含むが、バニラの `minecraft:magic` を自動的に含むわけではない。敵の押出しはPaladins側の `barrier_knockback_strength` と相手のKB耐性に従う。有害効果の免疫もnative LivingEntityImmunityを使用する。

補助MODはFabric ENTITY_LOADで本人のSTATEFUL護陣を一度だけ登録し、職の支給世代・試合世代・生存・参加状態を追跡する。死亡・退出・試合終了・職変更時にその護陣だけを除去。全エンティティの毎tick走査はしない。試合中の護陣には従来の `sf1_entity`・`sf1_epoch` も付ける。

回復の目印は `SpellEvents.HEAL`、防護付与は `SpellEvents.SPELL_CAST` の実対象を利用する。回復イベントのamountは要求回復量であり、満HPでの実際の増加量の数値表示ではない。敵に回復を通す独自処理は追加しない。

命中はFabric AFTER_DAMAGE、1回防護の成功は `Protection.tryProtect`、バリア等の免疫は `ServerPlayer.hurtServer` 時のnative `LivingEntityImmunity.isImmune` を使う。6HP以上で強い音・粒子。音は本人または攻撃者だけへ送り、連打時の音は2〜3tickで間引く。新規HUD・キー・パケット形式は追加しない。

詠唱円はSpell Engineの既存 `area_circle_1`。タンクは青、アサシン紫、回復系緑、護陣金。予備動作の長さに合わせた寿命で再生する。詠唱を途中でキャンセルした場合、送信済みの円が本来の短い寿命まで残る場合がある。メイジのメテオ予告は従来の着弾地点の危険円を維持する。

## ファイルと更新

- 統合データパック：`stateful_basic_attacks/`、`stateful_basic_attacks.zip`
- 言語・アイコン：`stateful_basic_attacks_resources/`、同名zip
- MOD：`stateful-basic-guard-0.2.0+26.2.jar`（旧0.1.1と置き換え。両方を同時に置かない）
- 補助MODソース：`stateful_basic_guard_source.zip`
- スキル設定一覧：`STATEFUL_CHAMPION_CONFIG.json`、`stateful_basic_attacks/champion_manifest.json`
- 詳細なチャンピオン仕様：[STATEFUL_CHAMPIONS.md](STATEFUL_CHAMPIONS.md)

変更対象は上記3スキル・アサシンのウルト予備動作・タンク/サポートのウルト開始音、追加の壁着弾JSON、アイテム説明・翻訳・2アイコン、補助MOD。既存スキルIDを変えていないため所有者・CD・ロードアウトの連携を維持する。スキルJSON変更はワールド退出・再入場、補助MOD変更はMinecraft再起動が必要。

## バックアップ

`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/combat-polish-20261128-221542`

原本statefulの事前複製、更新前パック、更新前MOD、リソースを保存。配置時には現在のテストワールドも保存してから複製する。原本statefulのファイルハッシュと既存の第三者jarを照合する。

## テスト結果

最終サーバー試験と実際のクライアント起動の記録を下記へ追記する。視覚・音の印象、移動しながらのチャージ、複数の実プレイヤーでの対戦は手動確認が必要。実行前の項目は成功扱いしない。

## 制約・未検証

- Phase 0のスキル単位の被弾中断設定は引き続き未実装。今回の予備動作はそれを解決するものではない。
- 地形を抜けない背後移動、段差・狭い通路・場外への移動制限は実マップで追加確認が必要。
- 護陣の状態異常免疫の各効果、近接・爆発・全学校の個別組合せは網羅試験していない。
- アサシンのnative MELEEウルトはクライアントの振り処理を使うため、BOTの詠唱検査だけで6段の実効ダメージを確認したとは扱わない。
- HPバーや通常攻撃の細かなアニメーション競合、6人の実機負荷は追加確認が必要。
- 既存の通常攻撃・職・チケット・占領の既知事項は各Phase資料も参照。今回は本番マップへ導入していない。


## 2026-11-30 サポートウルト更新

現行補助MODは0.3.0+26.2。サポートのウルトを範囲回復から減衰する追加HP20へ変更。詳細・配置・今回の試験結果は [STATEFUL_SUPPORT_WARD.md](STATEFUL_SUPPORT_WARD.md)。それ以外の戦闘改善は維持。
