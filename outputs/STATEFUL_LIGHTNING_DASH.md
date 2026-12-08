# 閃光六連・アサシンウルト 2026-12-01

## 仕様
0.3秒の予備動作、向いている水平方向へ最大10ブロックのブリンク。プレイヤーの全身当たり判定を0.25刻みで調べ、壁や頭上障害物の手前で止まる。着地点は0.6ブロック下までの足場を確認。安全な移動距離が0.5未満なら発動処理失敗（CD消費挙動は実機要確認）。
軌道中心高さ0.9、対象のヒットボックスに横1/縦0.4の許容幅を足して通過判定。敵対対象のみ、軌道開始からの障害物判定あり。範囲内の敵全員を確定。4tick後から2tickごとに計6段、各段physical_melee×1（基礎6なら各6・合計36、会心や防御前）。1〜5段KB0、最終段KB0.3、各段bypass_iframes。
捉えた敵に追撃するが、死亡・観戦・敵味方変更・術者の戦闘不可・世代変更・切断・ディメンション変更・試合終了で中止。発動後は距離や再度の照準一致を要求しない。CD40秒。ウルト後の既存バフを維持。

## 演出
既存Spell Engineのweapon_dual_slash_cross、weapon_dagger_throw/impactと、Rogues shadow_stepの音を再利用。移動軌道electric_spark/end_rod、各段sweep_attackと火花、音程を上げた命中音とHIT数actionbar。

## ファイル
既存独自補助MODにLightningDash.javaを追加。ultimate.jsonをCUSTOM stateful:lightning_dashへ変更。ダメージはcombat/lightning_cut.jsonとlightning_finish.json。第三者MODのjarは変更しない。

## 手動テスト
Minecraft再起動、STATEFUL_BASIC_ATTACKS_20261127に入る。
/function stateful:champion/test/enter
/trigger sf2_pick set 1
/function stateful:champion/test/targets
敵BOTへ向きを合わせスロット5を右クリック長押し。敵を抜けて着地し、遅れて6段の斬撃が発生するか確認。
/function stateful:champion/test/cooldown で再試行。壁際・段差・味方のみ・空振り・試合終了中断も確認が必要。

## 検証結果
Java25コンパイル成功。Minecraft26.2/Fabric0.19.3専用サーバーで起動・JSONロード成功。コンソール限定sf_dash_probe（#test=1）から本体launchを実行し、術者がZ0.5→10.5へ移動、敵BOTのHP80→74→68→62→56→50→44と6段すべて命中。味方へ変更した場合は80維持。これは実アイテム右クリック・詠唱・CD経由の検証ではない。追加した水色リングはコンパイル確認のみ。クライアントの最終演出、壁・段差・同時多数対象・無敵・復活・切断・試合終了の全組合せは未検証。テストログ work/lightning-dash/tests.log。
旧jarとテストワールドはinstances/stateful-worldedit/backups/lightning-dash-20261201。原本statefulは変更しない。

## 0.6.0 読込修正（2026-12-01）
ユーザー環境ログで、敵を確定した時にのみ生成するLightningDash$Cutが読込失敗していた。対象なしではCutを生成しないため、空振りでだけ移動する症状と一致。旧jarと新jar両方にクラスが存在することは確認できるが、実行中のクラスローダー状態までは断定できない。
補助MODを0.6.0+26.2の別ファイル名へ更新し、init時にCutを生成して遅延読込を避ける。新jarのZIP検査とクラス収録確認を実施。移動経路・足場の確認はgetBlockCollisionsへ変更し、通過中のプレイヤーを地形障害物と混同しないようにする。敵にブリンクしない主原因として確認できたのはクラス読込エラーであり、衝突判定は予防的な変更。
Minecraft全体の終了・再起動が必要。/reloadだけではMODクラスを読み直さない。元ワールドstatefulは変更しない。

0.6.0専用サーバーで起動成功。コンソール限定probeから敵BOTを軌道上に置いて発動し、10ブロック移動と6段（80→44）を確認。実プレイヤーの右クリック経由は再起動後の確認待ち。旧版jarはbackups/guard-060-loadfix-20261201へ移動しmodsは0.6.0のみ。
