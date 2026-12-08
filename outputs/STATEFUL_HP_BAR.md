# STATEFUL HPバーの目盛り・拡大

2026-11-27。Neat 26.2-50-FABRICを維持し、クライアント用の小さな追加MOD `stateful_neat_ticks 0.1.0+26.2` を実装・追加した。Neatおよび既存MODのjarは改変していない。戦闘・HP・チーム判定を変える処理はない。

## 表示

- 最大HPに対して10HPごとの位置に黒い縦線を描く。最大HP80なら10/20/30/40/50/60/70の7本で8区切り。最大HP20なら中央の1本。
- 減ったHP部分にも線を描くため、減少に伴って目盛りが動かない。最大HPが10の倍数でなければ最後の区画は10未満になる。
- Neatの `plateSize` を25→60に変更。通常バーは最低幅が約2.4倍。名前が特に長い場合はNeat本来の幅拡張が優先される。
- `plateSizeBoss` は50→70、`barHeight` は4→6。
- 現在HP・最大HP・割合表示は維持。視線判定、チーム名色、非表示判定はNeat本体の結果に従う。壁越し表示設定0も維持。
- 異常に大きい最大HP（2560超）では描画負荷を抑えるため10HPの整数倍へ目盛り間隔を間引く。通常の20/40/80/100HPでは10HP間隔。

## 実装

`NeatTicksMixin`をNeatのHealthBarRenderer.hookRenderの末尾へ追加。NeatRenderStateが描画許可した場合だけ、同じ座標・幅計算で区切り線のジオメトリを追加する。Neatの標準テキストより前の描画順に置く。

追加jar: `outputs/stateful-neat-ticks-0.1.0+26.2.jar`
ソース: `work/phase0/neat-ticks/src/net/stateful/hp/NeatTicksMixin.java`
ビルド: `python3 work/phase0/neat-ticks/build.py`（取得済みECJと現在のMinecraftライブラリを利用）。

バージョン依存を26.2 / Neat 26.2-50-FABRIC / Fabric Loader >=0.19.3 / Java>=25に限定。他バージョンへそのまま流用しない。クライアント専用で、専用サーバーへは配置しない。

設定: `~/Library/Application Support/minecraft/instances/stateful-worldedit/config/neat-client.json5`
追加先: 同インスタンスの `mods/`。
バックアップ詳細: `work/phase0/ticks-install.json`。config・mods・停止後のPhase0テストワールドを保存。元statefulは開いていない。

## 確認

Java25向けコンパイル成功。ユーザーが長いバーと目盛りの表示を実機確認済み。線が濃いという報告を受け、線のalphaを230/255から140/255（約55%）へ下げた。濃さ調整後の目視確認は未実施。最大HP80のBOTで7本の縦線、以前より長いバー、HP減少後にも線が固定されることを確認する。20HPの対象では線1本。壁越し・透明化の細かい試験は引き続き別項目。

## 戻し方

Minecraft終了後、追加した `stateful-neat-ticks-0.1.0+26.2.jar` をmods外へ移動すると目盛りだけを無効化できる。幅はneat-client.json5のplateSizeを25、plateSizeBossを50、barHeightを4へ戻す。元設定ファイルは上記バックアップ内にある。
