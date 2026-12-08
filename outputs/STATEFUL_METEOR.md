# STATEFUL：メテオ・レイン

メイジのスロット5（`stateful:champion/mage/ultimate`）を変更。通常攻撃の性能・他スキル・第三者MOD・原本statefulは維持。危険円のため、独自補助MODを0.1.1へ更新。

|項目|変更前|変更後|
|---|---:|---:|
|隕石の数|3発|12発（中心3＋周囲9）|
|追加発射間隔|5tick|4tick＝0.2ゲーム秒|
|散布半径|4|8（追加9発は半径8の円周上、角度ランダム）|
|落下高|10|24|
|落下速度|0.8|0.9ブロック/tick|
|隕石のモデル倍率|1|2.8|
|1発の着弾範囲|半径4|半径4.5|
|ダメージ係数|2|2.0（炎属性・追加増強）|
|KB係数|2|0.35|
|射程 / CD / 詠唱|40 / 30秒 / 基準1.6秒|維持|

第一弾から最後の発射まで2.2ゲーム秒、飛行も含め約3.5秒の隕石雨。3発を中心に重ねて火力を作り、残りで広い範囲へ圧力をかける。落下位置の外縁は直径16、着弾範囲を含む最大外縁は約25ブロック。全領域が均等に覆われるわけではない。

爆炎・煙・衝撃の円を拡大。着弾はexplosion_emitter粒子と拡大する衝撃波、低い爆発音（音量2.5・pitch0.65）を使用。数が4倍なので、1発の粒子量は抑えて同時描画を調整した。見た目の爆発であり、爆発処理・ブロック破壊・着火アクションは追加していない。

1発の基準値は `2.0 × 炎Spell Power × 距離減衰`。メイジの基礎値6なら中心最大12HP（会心・防御等の前）。3発の中央集中で最大36相当だが、着弾高さ・敵の移動・距離・会心・耐性等で実際は変わる。周囲の隕石も重なれば追加命中する。最終バランス値ではない。

## 実装

`data/stateful/spell/champion/mage/ultimate.json` の `deliver.meteor` を変更：

```json
{"launch_height":24,"launch_radius":8,"offset_requires_sequence":3,
 "follow_target_requires_sequence":0,"divergence_requires_sequence":0,
 "launch_properties":{"velocity":0.9,"extra_launch_count":11,"extra_launch_delay":4}}
```

`extra_launch_count` は初弾以外の数。`offset_requires_sequence:3` は0〜2番目を中心、3〜11番目を外側へ落とす指定。落下途中の追尾はしない。ただし、敵エンティティを狙った場合、各追加隕石の発射中心はその時点の敵位置になる既存実装を使用する。地面を狙えば指定地点が基準になる。完全に固定された円盤内へ均等散布する独自処理ではない。

`area_impact.radius=4.5`、`distance_dropoff=SQUARED`。モデル・パーティクル・音は既存素材を再利用。IDを変えず、所有者検査・CD管理・終了時の飛翔体回収と連携を維持する。

日本語名・説明、職別itemsのLore、champion_manifest、STATEFUL_CHAMPIONS.md、チャンピオン設定の説明を同期した。研究資料STATEFUL_SKILLS.mdは元MODの配布値を示すため変更しない。

## 危険円・迫力の追加（v2）

各隕石の着弾予定地点に赤い外周と、広がる橙色の内輪を出す。外周は着弾範囲の目安、内輪は落下が近づく演出。発射オフセットが確定した後に衝突地形を下向きへ探索し、実際の地表付近へ送る。既存の `spell_engine:area_circle_1` を着色・拡大するため、新しいHUDやクライアント専用MODは不要。

投射体生成イベントが水平位置のオフセットより前に呼ばれるため、サーバーtick末尾まで待って位置を確定する。そのために独自補助MODへ `MeteorTelegraph.java` を追加。円は表示粒子のみで、当たり判定・ブロック・表示エンティティを作らない。

円の表示時間は落下距離と速度から算出し、平地では約27tick（1.35秒）。途中で敵の頭上などに衝突すると予定より早く着弾する場合があり、フレーム単位の保証ではない。段差・斜面で地表が落下/爆風範囲から外れる場合は円を出さない。立体的な城壁・地下・激しい高低差は実マップで要検証。粒子は短い寿命で自然消滅し、試合終了時に一瞬残る場合がある。

隕石モデルは2.8倍へ、軌跡は炎6・煙2・焚き火煙1/配信へ増加。着弾の爆炎と衝撃波、低音を強化。12発（中心3＋周囲9）、1発係数は追加調整で1.2→2.0へ増強。半径4.5、CD30秒は維持。円は約半径4.5の表示目安で、外周の距離減衰を無くすものではない。

新補助jarは `stateful-basic-guard-0.1.1+26.2.jar`。色はSpell EngineのRGBA形式へ修正し、透明になる指定を解消。円画像の余白をサイズに補正し、終端付近まで濃さを保持する。旧0.1.0はバックアップへ保存し、mods内に両方置かない。通常攻撃の入力・CD・FFの既存コードは維持し、初期化時のMeteorTelegraph登録のみ追加した。今回の変更後に以前の52項目すべてを再実行した扱いにはしない。

## テストと未検証

専用ローカルFabricサーバーで、テスト専用プローブからSpellCastInteractor.requestCastを実行。12発の生成、中心3＋半径8付近の9発、敵へのダメージ、同じ着弾範囲の味方のHP不変、全弾の完了、地面のサンプル1地点が変化しないことを確認。結果は `STATEFUL_METEOR_TEST_RESULTS.json`、証拠ログは `work/meteor/server.log`。

全建築物の破壊テストや6人同時描画の性能測定をしたわけではない。地形操作がないことはJSON/既存配送実装でも確認。実画面の迫力、視界の妨げ、FPSと実戦バランスは確認待ち。

テスト用プローブは調査サーバー内だけで使用し、通常のMinecraftのmodsには導入しない。第三者MODのjarは変更しない。独自Basic Attack Guardは危険円用のサーバー処理を追加した0.1.1へ更新。

検証追記：12発の危険円について、地表の着弾列で送信処理が呼ばれることをログで確認（平地の地表Y=-60、半径4.5、表示目安27tick）。既存6項目と合わせ7項目PASS。最終的な色・透明度・画像余白補正はソース/API確認済みで、実画面の見え方は確認待ち。ログは `work/meteor-telegraph/server.log`。

最新バックアップ：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/meteor-telegraph-20261127-223715`（更新前テストワールドと旧補助jarを保持）。

## 使用方法

更新先は現在の `STATEFUL_BASIC_ATTACKS_20261127`。別のユーザー用テストワールドは増やさない。ワールドへ再入場後、チャンピオン試験モードなら次を実行する。

```mcfunction
/trigger sf2_pick set 2
/function stateful:champion/test/targets
```

スロット5を持ち、敵または地面へ向けて右クリック長押し。既存の基準詠唱1.6秒（Hasteで短縮）後に降る。繰り返し試す場合だけ `/function stateful:champion/test/cooldown` で試験CDを解除できる。試験モードにまだ入っていなければ、私物を保管して `/function stateful:champion/test/enter` を先に使う。

バックアップ：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/meteor-20261127-220139`。原本のコピーとハッシュ、更新前の現在テストワールドを保持。元の隕石定義等は `work/meteor/before/` にも保存。

出力パックとリソースZIPも更新済み。既存ワールドデータを戻す必要がない場合、バックアップから変更したJSON・items・manifest・resourcepacks/resources.zipだけを戻せる。

## ダメージ増強

係数1.2→2.0（約66.7%増）。JSON・manifestを出力/インストール先双方で更新。今回は数値変更の静的確認のみで、変更後の実ダメージは未測定。Minecraft 26.2のスキルレジストリへ反映するにはタイトルへ戻って同じワールドに再入場する。バックアップ：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/meteor-damage-20261127-225549`。


## 2026-11-28 戦闘改善追記

補助MODの現行版は `stateful-basic-guard 0.2.0+26.2`。通常攻撃4種とメテオの12発・係数2.0・危険円を維持し、スロット2等の役割・命中/回復/防護演出を更新した。操作と今回の試験結果は [STATEFUL_COMBAT_POLISH.md](STATEFUL_COMBAT_POLISH.md)。旧版jarと現行版jarは同時に入れない。
