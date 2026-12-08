# stateful 地形制作環境

Minecraft 26.2 / Fabric Loader 0.19.3 / WorldEdit 7.4.4-beta-01+b969a7f7e。
起動設定: stateful - WorldEdit
インスタンス: /Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit
ワールド本体: /Users/motok/Library/Application Support/minecraft/saves/stateful
インスタンスの saves/stateful は本体へのシンボリックリンクです。

## 変更
- /Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/config/worldedit/worldedit.properties の max-brush-radius を6から50へ変更。
- default-max-changed-blocks=-1 / max-changed-blocks=-1 は無制限のまま維持。
- 標準の最大射程500以内で各ブラシの射程を200ブロックに指定。
- config/worldedit/craftscripts/stateful-tools.js を追加。追加MODなし。
- バックアップ: /Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/terrain-tools-20261125-172547
  launcher_profiles.json、WorldEdit設定とセッション、ワールド全体を保存。

## 使用方法
1. ランチャーで stateful - WorldEdit を起動し、stateful を開く。
2. チャットで /cs stateful-tools.js を実行。
3. “Stateful: 6 terrain brushes ready” の表示を確認。
4. 対応する道具を持ち、右クリックで使用。

| 道具 | 相当するコマンド |
|---|---|
| 木のシャベル | /br sphere sand 3 |
| 石のシャベル | /br sphere sand 5 |
| 鉄のシャベル | /br sphere sand 10 |
| 木のクワ | /br smooth 3 |
| 石のクワ | /br smooth 5 |
| 鉄のクワ | /br smooth 10 |

smooth は既定と同じ4回処理、フィルター指定なし。アイテムの種類単位の割り当てなので同じ種類の道具すべてに適用されます。道具を配布・置換する処理はありません。既存の6種類のブラシ割り当ては一括設定時に置き換わります。

WorldEdit標準ではシングルプレイ退出後にブラシ割り当てを保持できません。再入場・再起動ごとに /cs stateful-tools.js を1回実行してください。スクリプトはディスク上に保持されます。自動実行ではありません。

個別調整: 道具を持って /size 50、/range 200。解除: /brush none。
戻す: 同じセッション内で //undo。WorldEditの履歴は退出後に失われるため、大規模制作前はワールドをバックアップしてください。半径50は1回で約52万ブロックが対象になり、処理が重くなることがあります。

## 検証
導入済みjar内のRhinoでスクリプトの構文コンパイル成功。導入済みWorldEditのAPIシグネチャ確認成功。ワールド内の全ファイルのSHA-256が作業前後で一致。
画面操作ツールがランチャーへの入力を noWindowsAvailable で拒否したため、ゲーム内実行・割り当ては未確認です。初回は上記コマンドで適用してください。

## 元に戻す
Minecraftを終了してから、バックアップの worldedit/worldedit.properties をインスタンスの config/worldedit/worldedit.properties にコピーしてください。作成した stateful-tools.js は不要なら取り除けます。今回ワールドの内容に変更はありません。

参照:
https://github.com/EngineHub/WorldEditDocs/blob/master/source/usage/general/sessions.rst
https://worldedit.enginehub.org/en/latest/usage/other/craftscripts/
