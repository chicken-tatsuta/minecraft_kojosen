# STATEFUL

Minecraft Java 26.2 / Fabric Loader 0.19.3上で動く、3vs3の拠点争奪ゲーム。
現時点の実装バージョンは **1.3.0+26.2**。

## 実装済み
- `/start`：チーム編成・キャラピック・準備完了から試合へ。
- `/start ai`：空き枠をプレイヤーBOTで補充。
- アサシン・メイジ・タンク・サポート。重複選択可、構成のサジェストあり。
- ホットバー1の通常攻撃、2〜5の専用スキルを右クリックで使用。
- A/B拠点、100点先取、制限5分、死亡・復活・試合終了・リセット。
- 専用HUD、HPバー、キルログ、TEAM WIPE、勝敗演出。
- BOTの回復・防護・スキル判断、距離調整、拠点判断。
- タンクULT：半径9、初撃スタン、追撃2回。詳細・未検証事項は下記資料。

## 構成
| パス | 内容 |
|---|---|
| `work/hud/src` | HUD、キャラ選択、進行連携、プレイヤーBOT |
| `work/hud/resources` | HUD画像・通知音・フォントとライセンス |
| `work/basic-attacks/guard/src` | 戦闘制御・各職固有処理 |
| `work/integration/resources` | Mixin定義 |
| `work/integration/build.py` | 統合MODのビルド |
| `outputs/stateful_basic_attacks` | 現在のゲーム用データパック |
| `outputs/stateful_basic_attacks_resources` | スキル表示用リソースパック |
| `outputs/*.md` | 調査・各Phase・変更内容・検証記録 |

ワールド、建築データ、バックアップ、配布jar、Minecraft本体、認証データ、生成ログは含めない。
資料には過去の版の記録もある。最新の実装と検証結果は
[AI・タンク更新](outputs/STATEFUL_AI_TANK_UPDATE.md)、
[HUD整理](outputs/STATEFUL_HUD_QUIET.md)、
[統合ガイド](outputs/STATEFUL_INTEGRATION.md)を参照。

## ビルド
Python 3、Java 25、Java 25に対応したEclipse ECJが必要。
Minecraft26.2本体・Fabric環境・依存MODを公式配布元から用意する。依存jarは同梱しない。
既存環境では次でビルド可能：

```sh
python3 work/integration/build.py
```

別環境では環境変数を指定する：

```sh
export MINECRAFT_DIR="/path/to/minecraft"
export STATEFUL_INSTANCE_DIR="/path/to/stateful-instance"
export ECJ_JAR="/path/to/ecj.jar"
python3 work/integration/build.py
```

- Minecraft本体：`$MINECRAFT_DIR/versions/26.2/26.2.jar`
- ライブラリ：`$MINECRAFT_DIR/libraries/`（Fabric関連を含む）
- 依存MOD：`$STATEFUL_INSTANCE_DIR/mods/`
- macOS以外や任意のJava 25を使う場合は`STATEFUL_JAVA`にJava 25のjava実行ファイルを指定する。macOSの同梱ランタイムがない場合は`JAVA_HOME`も使用する。
- 初期配置はmacOS公式ランチャーのJavaランタイムを使用。
- Fabric APIの内部モジュールjarが必要な場合は`work/basic-attacks/guard/deps/`へ展開する（Git対象外）。
- 出力：`outputs/stateful-1.3.0+26.2.jar`

主な依存：Fabric API、Spell Engine、Spell Power、Wizards、Rogues & Warriors、Paladins & Priests、各依存ライブラリ。BOTはFabric Carpetを使用。
厳密な導入版は[セットアップ資料](outputs/STATEFUL_MOD_SETUP.md)と[プレイヤーBOT資料](outputs/STATEFUL_PLAYER_BOTS.md)を参照。

## 導入・検証
既存ワールドをバックアップし、まず別のテストワールドで使う。
統合jarをmodsへ配置し、`outputs/stateful_basic_attacks`をワールドのdatapacksへ配置する。
起動・終了が必要なMOD更新中はMinecraftを完全終了する。
このリポジトリへのプッシュはゲーム環境を自動変更しない。

実行済みテストと未検証項目は各資料で区別している。
6人の実プレイヤーによるLAN試験、複雑な城壁のBOT移動、最新演出の見た目とバランスは継続確認が必要。

## 外部素材
MarcellusフォントはSIL Open Font License 1.1。
`work/hud/resources/META-INF/licenses/`と`NOTICE.txt`を参照。
既存MODのモデル・音などはリソースIDで参照する。既存MOD本体はこのリポジトリに同梱しない。
