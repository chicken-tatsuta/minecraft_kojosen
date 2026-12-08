# STATEFUL 戦闘基盤MOD 導入結果

実施日：2026-11-27（日本時間）。

## 導入状態

指定された4つのMODと必要依存6つを導入し、Minecraft 26.2 / Fabric Loader 0.19.3でクライアントと別のシングルプレイテストワールドを起動した。WorldEdit、6本のブラシ復元、戦闘アイテムの登録/支給、Fireballの実際の発動を確認。

Minecraft本体のUIは操作ツールが認識しなかったため、ランチャー起動後は専用テストワールドへのQuick Playとテスト専用データパックを使用。右クリック等の手動操作はユーザーが担当し、成功した技能イベントをログで確認している。すべてを自動操作で実機確認したという意味ではない。

## 対象環境

- 起動設定：`stateful - WorldEdit`
- Minecraft：`26.2`（変更なし）
- Fabric Loader：`0.19.3`（変更なし）
- ゲームディレクトリ：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit`
- stateful本体：`/Users/motok/Library/Application Support/minecraft/saves/stateful`（インスタンスからシンボリックリンク）
- 実行Java：Microsoft OpenJDK `25.0.5.1`、ARM64。起動プロセスの実行パスと `java -version`、ログの `JAVA_25` を確認。
- メモリ：既存の `-Xms2G -Xmx4G` を維持。
- Java/MC/Loaderを変更せず、既存Fabric APIとWorldEditを保持。

## MODとダウンロード元

| MOD | jar内version | 配置ファイル | 配布元 |
|---|---|---|---|
| spell-engine | `1.10.9+26.2` | `spell_engine-fabric-1.10.9+26.2.jar` | [Modrinth](https://modrinth.com/mod/spell-engine/version/QBsRwj9A) / [primary jar](https://cdn.modrinth.com/data/XvoWJaA2/versions/QBsRwj9A/spell_engine-fabric-1.10.9%2B26.2.jar) |
| wizards | `3.1.3.003+26.2` | `wizards-fabric-3.1.3.003+26.2.jar` | [Modrinth](https://modrinth.com/mod/wizards/version/P9kBKtsV) / [primary jar](https://cdn.modrinth.com/data/NkGaQMDA/versions/P9kBKtsV/wizards-fabric-3.1.3.003%2B26.2.jar) |
| rogues-and-warriors | `3.1.3.003+26.2` | `rogues-fabric-3.1.3.003+26.2.jar` | [Modrinth](https://modrinth.com/mod/rogues-and-warriors/version/rlNs4IpI) / [primary jar](https://cdn.modrinth.com/data/3MKqoGuP/versions/rlNs4IpI/rogues-fabric-3.1.3.003%2B26.2.jar) |
| paladins-and-priests | `3.1.3.003+26.2` | `paladins-fabric-3.1.3.003+26.2.jar` | [Modrinth](https://modrinth.com/mod/paladins-and-priests/version/efOiZaIv) / [primary jar](https://cdn.modrinth.com/data/FxXkHaLe/versions/efOiZaIv/paladins-fabric-3.1.3.003%2B26.2.jar) |
| cloth-config | `26.2.155` | `cloth-config-26.2.155.jar` | [Modrinth](https://modrinth.com/mod/cloth-config/version/Nv3xnWXd) / [primary jar](https://cdn.modrinth.com/data/9s6osm5g/versions/Nv3xnWXd/cloth-config-26.2.155.jar) |
| player-animation-library | `1.2.9+mc.26.2` | `PlayerAnimationLibMerged-1.2.9+mc.26.2.jar` | [Modrinth](https://modrinth.com/mod/player-animation-library/version/HehiWi0E) / [primary jar](https://cdn.modrinth.com/data/ha1mEyJS/versions/HehiWi0E/PlayerAnimationLibMerged-1.2.9%2Bmc.26.2.jar) |
| spell-power | `1.6.2+26.2` | `spell_power-fabric-1.6.2+26.2.jar` | [Modrinth](https://modrinth.com/mod/spell-power/version/hZSvBdgk) / [primary jar](https://cdn.modrinth.com/data/8ooWzSQP/versions/hZSvBdgk/spell_power-fabric-1.6.2%2B26.2.jar) |
| armor-model-api | `1.1.2+26.2` | `armor_model_api-fabric-1.1.2+26.2.jar` | [Modrinth](https://modrinth.com/mod/armor-model-api/version/v25Jo0f4) / [primary jar](https://cdn.modrinth.com/data/onz2NN2n/versions/v25Jo0f4/armor_model_api-fabric-1.1.2%2B26.2.jar) |
| runes | `1.3.2+26.2` | `runes-fabric-1.3.2+26.2.jar` | [Modrinth](https://modrinth.com/mod/runes/version/rrNHR0aU) / [primary jar](https://cdn.modrinth.com/data/lP9Yrr1E/versions/rrNHR0aU/runes-fabric-1.3.2%2B26.2.jar) |
| structure-pool-api | `1.3.0+26.2` | `structure_pool_api-fabric-1.3.0+26.2.jar` | [Modrinth](https://modrinth.com/mod/structure-pool-api/version/JO33Bce1) / [primary jar](https://cdn.modrinth.com/data/LrYZi08Q/versions/JO33Bce1/structure_pool_api-fabric-1.3.0%2B26.2.jar) |
| Fabric API（既存） | `0.161.0+26.2` | `fabric-api-0.161.0+26.2.jar` | [配布版](https://modrinth.com/mod/fabric-api/version/ewUK83HI) |
| WorldEdit（既存） | `7.4.4-beta-01+b969a7f7e` | `worldedit-mod-7.4.4-beta-01.jar` | [配布版](https://modrinth.com/plugin/worldedit/version/ZL2VC7dm) |

新規10ファイル、既存2ファイル、mods直下は計12 jar。重複追加なし。新規jarはModrinth primary URLから取得し、SHA-512公開値との一致を確認。RPG 3種は起動ログで `3.1.3.3+26.2` と正規化表示されるが、取得した指定版 `.003` と異なるjarへ変更したわけではない。

### 依存関係

各jarのfabric.mod.jsonと、内包jarも再帰的に確認した。Fabric本体・Java・Minecraftを除く要求IDの欠落は0件。最終的なバージョン制約/競合解決はFabric Loaderでの起動成功も併せて確認した。

- **spell_engine**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`fabric-api *`、`java >=25`、`cloth-config >=26.2.155`、`player_animation_library *`、`spell_power >=1.6.1+26.2`。
- **wizards**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`fabric-api *`、`java >=25`、`armor_model_api >=1.1.0+26.2`、`spell_engine >=1.10.5+26.2`、`runes >=1.3.2+26.2`、`structure_pool_api *`。
- **rogues**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`java >=25`、`fabric-api *`、`armor_model_api >=1.1.0+26.2`、`spell_engine >=1.10.5+26.2`、`structure_pool_api *`。
- **paladins**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`armor_model_api >=1.1.0+26.2`、`spell_engine >=1.10.5+26.2`、`spell_power *`、`runes >=1.3.2+26.2`、`structure_pool_api *`、`fabric-api *`、`java >=25`。
- **cloth-config**：`fabricloader >=0.14.0`、`minecraft >=26.2-`。
- **player_animation_library**：`fabricloader >=0.19.3`、`minecraft >=26.2`、`fabric-resource-loader-v1 *`、`fabric-command-api-v2 *`。
- **spell_power**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`java >=25`、`fabric-api *`。
- **armor_model_api**：`fabricloader >=0.19.3`、`minecraft >=26.2`、`java >=25`、`fabric-rendering-v1 *`、`fabric-resource-loader-v1 *`。
- **runes**：`minecraft >=26.2`、`fabricloader >=0.19.3`、`java >=25`、`fabric-api *`。
- **structure_pool_api**：`fabricloader >=0.19.3`、`fabric-api *`、`minecraft >=26.2`、`java >=25`。

Fabric API内のresource loader / command / rendering等は既存の対応版が供給。tiny_config、BundleAPI、Player Animation Library内のMochaランタイム等は内包依存で供給され、別jarを追加していない。Trinkets、Ranged Weapon API、Better Combat等は今回の要求された必須依存ではないため追加していない。

## バックアップと既存環境の保持

バックアップ：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/combat-mods-20261127-111057`

- `stateful-world/`：stateful本体の完全コピー。
- `config/`：導入前のインスタンス設定全体（schematics、craftscripts、進捗を含む）。
- `mods/`：導入前の2 jar。
- `options.txt`、`launcher_profiles.json`。
- `sha256-before.json`：導入前のworld/config/mods各ファイルのハッシュ。
- `*-villages.generated-default.json`：初回起動後に生成されたMOD標準の村設定。
- `terrain-import-guide.md`：schematic監視エラーを回避するため、監視対象外へ移動した説明書。元の説明書はこのバックアップと既存outputs側に保持。

検証：stateful本体116ファイルのSHA-256が導入前と一致。既存WorldEdit/Fabric APIのjarは同一。導入前からあるCraftScriptはすべてハッシュ一致。statefulには入っておらず、地形・建築物を直接変更していない。既存の地形拡大データ/進捗は維持。

### 復元方法

1. Minecraftを保存して終了する。
2. 新規10 jarをmodsから別フォルダへ退避する（上の表を参照）。
3. 必要ならバックアップのconfig/optionsを戻す。導入後の新しい設定も戻す前に別途保存する。
4. ワールドを戻す必要がある場合だけ、Minecraft終了中にバックアップのstateful-worldを元の保存先へ復元する。今回は本体が未変更なので、通常はワールドの復元不要。
5. MC 26.2 / Loader 0.19.3 / 元の2 jarで起動する。

## 変更・追加したファイル

- インスタンスの`mods/`：新規10 jarを追加。
- `config/wizards/`、`rogues/`、`paladins/`、`spell_engine/`、その他依存の設定：初回起動により生成。
- `config/{wizards,rogues,paladins}/villages.json`：`entries`を空配列へ変更（次節）。
- `config/worldedit/craftscripts/stateful-setup-check.js`：専用テストワールドでだけ動く、ブラシ半径/射程とitem登録を検査する補助スクリプト。地形編集はしない。
- `config/worldedit/stateful-setup-check-result.json`：検査結果。
- `saves/STATEFUL_MOD_TEST_20261127/`：完全に別の新規テストワールド。元の地形/players/chunksはコピーしていない。ワールド形式のメタデータとフラット生成設定を元に、別seedの検証用ワールドを作った。
- テストワールド内`datapacks/stateful_setup_probe/`：item支給、cast検知、WorldEdit検査、CD検査用。stateful本体のdatapacksは変更していない。
- schematic監視対象内の日本語名の使い方.mdをバックアップへ移動。schematic/manifest/インポートJS本体は変更しない。
- ゲーム自身によるlogs/options等の通常更新。起動設定のMC/Loader/gameDir/Java引数は変更なし（ランチャーによる最終使用時刻等の通常更新を除く）。

## 自然生成の抑制

`wizards/villages.json`、`rogues/villages.json`、`paladins/villages.json`を以下に変更し、2回目のクライアント起動後も空配列が維持されることを確認。

```json
{"entries": []}
```

根拠：各MODの村人登録がStructurePoolAPI.injectAll(config)を呼び、Structure Pool APIの実装はconfig.entriesを注入する。今回Lithostitchedは未導入なので、これが使用される分岐。今後Lithostitchedを入れるとdata側の生成経路が別になるため再確認が必要。

既存の村や生成済み建築を削除する変更ではなく、新たな村poolへの追加を止める設定。選択した10 jarには鉱石/featureのworldgenリソースを確認できず、鉱石生成スイッチ等を推測で追加していない。すべての将来の自然生成・別MODの生成まで無効化した保証はしない。

## 起動テスト結果

| 項目 | 結果・根拠 |
|---|---|
| 1回目のクライアント起動 | 成功。11:12台、Fabricが指定MODとWorldEditを読み込み、OpenGL・リソース・音声の初期化完了。 |
| 2回目のクライアント起動 | 成功。自然生成設定変更後、同じ認証・Java/MC/LoaderでQuick Play。 |
| 別テストワールド | 11:17台、integrated server 26.2起動、プレイヤー参加をログで確認。 |
| 依存解決・Mixin | 起動を止める不足/競合/クラッシュなし。 |
| WorldEdit | 読み込みログとworldedit version、CraftScriptの実行成功。 |

テストワールドの初回probe関数に不明item IDがあり、テスト用コマンドだけ修正して/reloadで回復。MOD jarを別版へ替える必要はなかった。

## 動作確認結果

| 項目 | 結果 |
|---|---|
| WorldEditの使用 | 実機確認：/cs stateful-tools.js と検査スクリプトが成功。 |
| 既存ブラシ | 実機確認：木/石/鉄シャベル半径3/5/10、木/石/鉄クワ3/5/10、全射程200。 |
| ブラシの永続化 | 既存の一括復元CraftScriptを維持。WorldEdit本来の「退出後も全ブラシ自動保持」へ変更したわけではない。 |
| 武器・防具・書 | 指定item/component付きの支給コマンドがテストワールドで実行され、registry検査も成功。 |
| Fireball | 実機確認：ユーザー操作により複数回発動。spell_engine:spell_cast triggerから成功イベントを記録。 |
| 専用itemの右クリック | ユーザーが右クリックを試し、対応するFireball castイベントが11:19台からログに複数記録。 |
| 魔法の命中後ダメージ | 定量的なHP測定は未実施。castイベントは発動確認であり全弾命中の証明ではない。 |
| メイス・投げナイフ | ユーザー実機確認：使用時にCDがあり、その間は剣のFireballも発動できなかった。命中ダメージの定量検証は未実施。 |
| CD持ち替え回避 | ユーザー実機確認：Frost Novaを木の剣で発動した後、石の剣へ持ち替えても再発動できなかった。今回の組合せでは持ち替えによるCD回避は起きなかった。正確な秒数・全技能/全装備は未計測。 |

### 確認に使用した基本コマンド

```mcfunction
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"MAGIC",spell_ids:["wizards:fireball"]}] 1
```

この版の魔導書は、たとえば `wizards:spell_book/fire` という独立itemではない。`spell_engine:spell_book` にpool/学習済みspell_idsとitem_modelを設定する形式。テスト関数では実際にパース・支給成功したこの形式を使用した。

CD確認ではFireballのCD省略=0秒を使わず、Frost NovaをCONTAINEDで持たせた木の剣/石の剣を支給。同じskill IDの10秒CDが持ち替えで消えないか確認する。

## 問題と対応

- **JavaゲームウィンドウをUI操作ツールが列挙できない**：ランチャーはキーボードで起動できた。本体はQuick Playで専用テストワールドへ起動し、テストデータパックとユーザー手動操作で確認。未実施を実施済みと記載しない。
- **テストコマンドの魔導書ID誤り**：独立した書itemを想定してunknown itemになった。共通spell_engine:spell_book + component方式へ修正。probeの/reload後にコマンド/WorldEdit検査が完了。
- **WorldEditのIllegal file detected警告**：以前の地形出力フォルダにあった日本語名の説明書が監視に引っかかった。説明書をバックアップへ移して保持し、schematic本体は変更しない。移動後の次回起動で警告消失を再確認する必要がある。
- **ranged_weapon:haste属性の解決警告**：Paladinsの汎用バフ設定が、未導入のRanged Weapon API属性を参照。必須依存ではなく、起動と今回のFireball/WorldEdit検査を妨げていない。不要な追加MODで警告だけを消す対応はしない。弓系拡張の採用時に再検証。
- **OpenGLシェーダー属性警告**：描画初期化は完了しておりクラッシュはない。広範な描画不具合がないかの目視確認は未網羅。

## 未検証・未実装

- 6人LAN・専用サーバー・FF・敵味方・全技能・長時間負荷。
- 近接技能の命中ダメージ・全アニメーション、すべての防具モデル/魔導書binding UI、サバイバルの消費コスト。
- CDの正確な秒数、全技能/全装備の持ち替え・再接続・死亡を使った回避検証。今回の木/石の剣のFrost Nova持ち替えはユーザー実機確認済み。
- 生成抑制後の新規村の実地比較。設定とコード経路は確認済み。
- チャンピオン/チケット/拠点/競技用バランス等は一切実装していない。テストデータパックは別世界での検査だけ。

## 将来の専用サーバー移行

同じMinecraft 26.2、Fabric Loader 0.19.3、Java25以上を用意し、上の12 jarを基本セットとして移行する。WorldEditは建築管理に必要なら継続導入。新規10 jar＋Fabric APIは今回の戦闘MODセットとして揃える。クライアントも同じ対応版を使用する。

- 新規10 jarと内包依存は本書の表・依存一覧どおり。
- GUI/アニメーション専用に見える依存でもfabric.mod.jsonに必須宣言があるため、独断でサーバーから外さず、専用サーバーの実起動で検証する。
- villagers設定の空entries、Spell Engine server設定、必要なWorldEdit設定/スクリプトを移す。client設定をserver設定として丸ごと流用しない。
- stateful保存フォルダを停止中にコピーし、シンボリックリンクではなく実データを移送する。テストワールドとtest probeは本番のゲームルールには不要。
- 専用サーバーでの起動は今回は行っていない。新しい環境の利用条件・認証・通信設定、6人負荷を別途確認する。

## ユーザー実機確認の追記（2026-11-27）

- Fireballを付けた木の剣は、独立した待機CDを感じず、チャージのような待ちがあった。選択版Fireballのactive.cast.duration=1.5秒、cooldown.duration省略の既定0と整合する。CHARGE型の強度可変ではなく通常の詠唱。
- メイスと投げナイフにはCDがあった。そのCD中は剣のFireballも使えなかったとの報告。これらの共通武器技能とFireballはいずれもcost.cooldown.group="weapon"を持ち、共有CDの挙動と整合する。今回は競技用に分離する変更は行っていない。
- Frost Novaを木の剣で発動した直後、石の剣では発動できなかった。今回の組合せでのCD持ち替え回避不可を確認。全技能へ一般化した保証ではない。
- 上記の操作観察はユーザー提供。Fireball発動はログでも確認した。Frost Novaの正確な残り秒数は計測していない。
