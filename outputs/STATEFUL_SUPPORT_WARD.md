# STATEFUL サポートウルト：減衰する追加HP

2026-11-30。サポートのスロット5「救済の環」を範囲回復から一時的な追加HPへ変更。単体回復のスロット3は維持。

## 性能

- 自分と半径8ブロックの味方プレイヤーへ、固定20HP（ハート10個）の黄色い衝撃吸収HPを付与。敵・観戦者を除外。3D距離で判定。
- 3秒（60tick）は時間による減少なし。被弾はこの間も追加HPから消費。
- 3.1秒時点から0.1秒（2tick）ごとに残量を1HP減らす。被弾がなければ5秒時点で終了。
- 防御計算後のダメージをMinecraft標準の衝撃吸収で受ける。追加HPが足りなければ残りは通常HPへ入る。最大HPは増やさず、通常HPも回復しない。
- 受けた本人の死亡・職変更、試合終了・リセットで解除。通常プレイヤーの切断時も解除する。試験退出時も解除。
- 再使用時はこのウルト分を除去して20HPへ再付与。ウルト同士は加算しない。
- CD30秒・基準詠唱1秒、既存の範囲演出を維持。Spell Power・会心で20HPが増えることはない。
- 時間はサーバーtick基準。ポーズ中は停止し、低TPS時には実時間より長くなる。

付与者が死んでも、生存する味方に既に付与した分は自身のタイマーで継続する。解除判定の「死亡・職変更」は効果を受けた本人に対するもの。

## 使用方法

Minecraftを通常の「stateful - WorldEdit」で起動し、テストワールド `STATEFUL_BASIC_ATTACKS_20261127` を選ぶ。原本statefulで検証しない。

```mcfunction
/function stateful:champion/test/enter
/trigger sf2_pick set 4
/function stateful:champion/test/resupply
/function stateful:champion/test/targets
```

既に試験モードならenterは不要。スロット5を右クリック長押しで発動。再試験は `/function stateful:champion/test/cooldown`。本人の黄色いハートが3秒後に減るかを見る。

## 実装

専用IDは従来どおり `stateful:champion/support/ultimate`。JSONの `impacts[].action` を `CUSTOM`、`custom.handler=stateful:decaying_ward`、intentをHELPFULに変更。既存の詠唱・放出・着弾パーティクルを再利用する。

補助MOD **stateful-basic-guard 0.3.1+26.2** の `DecayingWard.java` がnative CustomImpactを登録。EntityRelations.ALLY、射程8、同一ディメンション、生存・観戦・参加状態をサーバーで再確認する。試合では有効な参加者、検証モードでは同チームのプレイヤーBOTも対象。

`minecraft:max_absorption` に専用の一時modifier `stateful:decaying_ward` を+20し、`setAbsorptionAmount` で残量を設定。Potionの継続再付与はせず、被弾で失った量を復元しない。各対象の職支給世代・試合世代・試合状態と付与時刻を追跡する。tick内で観測した吸収HP減少をこのウルト分から先に引き、残量を2tick間隔で減らす。

専用modifierと未消費のウルト分だけを解除する。他の吸収HPが同時に付与・除去される複雑な組合せは未検証。複数のシールド提供システムを追加するときは、共有するバニラの衝撃吸収プールとの競合を再検証する。

## 変更ファイル

- `stateful_basic_attacks/data/stateful/spell/champion/support/ultimate.json`
- `stateful_basic_attacks/data/stateful/function/champion/support/items.mcfunction` のスロット5説明
- `stateful_basic_attacks/champion_manifest.json`
- `STATEFUL_CHAMPION_CONFIG.json`、`STATEFUL_CHAMPIONS.md`
- `stateful_basic_attacks_resources/assets/stateful/lang/{ja_jp,en_us}.json`
- 補助MOD `BasicGuard.java`（初期化追加）、`DecayingWard.java`（新規）、build.py
- 配布用のデータパックzip・リソースzip・ソースzip

第三者MODのjar、Minecraft/Fabricのバージョン、WorldEdit、原本のワールドは変更していない。補助MODは旧0.2.0をバックアップして0.3.1へ置換。同時に2版を置かない。専用の計測用probe MODはユーザー環境へ入れていない。

## 検証

Minecraft 26.2 / Fabric0.19.3 の別ローカルサーバーで、CarpetのプレイヤーBOTとnative Spell Engineの詠唱経路を使用。クライアント表示や実プレイヤーでの確認と混同しない。

確認済み：自分20HP／味方20HP／敵除外／8.1ブロック対象除外／通常HP・最大HPを変えない／60tick維持／62tickで19HP／次の2tickで18HP／7ダメージで11HP・通常HP不変／残量から減衰／自然終了で専用属性modifier除去／再付与で20へ更新／試合終了状態で本人と味方から解除／実際の職変更後に本人から解除／致死ダメージによる死亡イベント内でHP・modifier解除。

試験途中でCarpetの `/kill` がBOTを切断する経路と、実際の死亡を取り違えた。その場でのエンティティ検索は失敗するため、解除試験を致死ダメージ＋AFTER_DEATHイベントでやり直し、成功を確認した。その他、試験終了後に観戦状態や不在BOTを引き継いだケースは前提を修正して再試験。未付与で0だっただけの結果を解除の根拠にはしていない。

証跡：`work/support-ward/first-tests.log`、`death-tests.log`、`results.json`。最終集計は全項目PASS。基本の範囲・時間は実際の追加HP値をサーバーから取得した。

未検証：黄色いハートの見た目、Neatの相手HPバーへの吸収HP表示、複数実プレイヤーの試合、他の吸収効果との併用、クラッシュを挟んだ復旧。通常切断は解除フックを実装したが、今回のBOTは通常のネットワーク切断経路とは異なるため実プレイヤーで追加確認する。

## 配置とバックアップ

配置先：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/saves/STATEFUL_BASIC_ATTACKS_20261127/datapacks/stateful_basic_attacks`

バックアップ：`/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/support-ward-20261130-154008`

原本stateful、更新前のテストワールド・mods・パックをバックアップ。配置後に原本の全ファイルと第三者jarのハッシュが事前値と一致することを確認した。

最後のテストでディスク空き約50MBとMinecraftのLow disk space警告を確認した。テストサーバーは正常終了し、ユーザー用Minecraftは起動していない。ワールド保護のため、空き容量を確保してから起動する。


## 強化対象の継続エフェクト（0.3.1）

黄色いハートと本人への付与を維持。追加HPが残る対象の体の周囲へ、金色の光が螺旋状に回るエフェクトを追加した。6点の短寿命パーティクルを4tickごとに送信（1人あたり約30粒子/秒）。被弾で枯渇・自然減衰・死亡・職変更・終了で送信停止。直前に出した粒子は短い寿命で消える。壁越しの常時輪郭表示や地形変更は追加しない。サーバーのパーティクル設定を下げると見えづらい場合があり、実際の見た目は手動確認が必要。

0.3.1の別サーバー起動・自分/味方への20HP・敵/範囲外除外・自然終了・modifier解除を再確認。パーティクル送信中のサーバー例外なし。実画面の視認性は未検証。既存インスタンスの補助MODを0.3.1へ更新済み。原本statefulのファイルには触れていない。
