# STATEFUL 1.3.0：BOT判断とタンクULT

## BOT
- 8tick間隔でスキル判断。詠唱中は持ち替えず、対象方向・対象スナップショットを維持。CHARGEは95%以上で正規のrequestEndを送る。
- SpellRegistry・SpellCastInteractor・標準CDを使用。CDの解除、詠唱時間の省略、直接HP減算は行わない。
- サポート：HP85%未満の味方を優先回復。低HPの周囲味方へULT、防護も使用。対象には自身を含む。
- タンク：近くに敵2人以上、または低HPで近敵がいる時ULT。結界、捕縛網、薙ぎ払いを距離で選択。
- メイジ：近距離では拘束・範囲攻撃、遠距離ではチャージ砲。近くに複数敵がいる時メテオ。
- アサシン：投刃、近距離の集団・低HP敵にULTを判断。帰還・逃走スキルのAI判断は未実装。
- メイジ・サポートは敵が5ブロック以内だと安全な地面を確認して後退。近接で追跡が必要な時は既存A*を利用。
- 敵の探索は32ブロック・視線が通る相手だけ。近くの弱った敵を優先。透明な敵は検索対象外。
- 14ブロック以上離れた敵の追跡より未占領拠点を優先。既に味方が多い拠点の目的地コストを加算して分散。
- `/sfbot status` に実際のSPELL_CAST累計とタンク衝撃波カウンタを追加（チャットへの自動連打なし）。

## タンクULT：氷結領域
- 半径7→9、詠唱0.8秒、CD40秒を維持。
- 初撃：frost係数2→4、KB0.8→0.3。凍結からspell_engine:stun 1.5秒へ変更。
- 0.6秒後・1.2秒後に係数1.5の追撃。各追撃で鈍足IIIを2秒。
- 初期frost=3で、補正・防御前の合計は12+4.5+4.5=21。クリティカル・耐性・装備などで実効値は変わる。実効21を保証しない。
- 緑の初撃エフェクトと拡大する衝撃波。地形変更・爆発エンティティは使わない。
- 追撃は発動地点から半径9、上下3、HOSTILE、視線が通る生存対象だけ。正式対戦プレイヤーはcanFightを要求。テスト対象タグは許可。
- 追撃は発動者の死亡・切断・ワールド移動・職世代変更・試合epoch変更・試合終了でキャンセル。
- 発動後の既存タンクバフ（移速・KB耐性・防御）は維持。

## 実装
- `work/hud/src/net/stateful/hud/core/PlayerBots.java`
- `work/basic-attacks/guard/src/net/stateful/basic/TankQuake.java`
- `outputs/stateful_basic_attacks/data/stateful/spell/champion/tank/ultimate.json`
- `outputs/stateful_basic_attacks/data/stateful/spell/combat/tank_quake.json`
- タンクitems.mcfunctionのLore、スキル翻訳説明。

## 実行済み検証
独立した26.2/Fabric0.19.3専用テストサーバーで6体のプレイヤーを用いた。HumanQAは非AIのCarpet偽プレイヤー、他5体はAI。実プレイヤー6人のテストではない。
- 自動ピック5/6→HumanQA準備→6/6で開始。
- 同じ平地に両チームを配置するテスト操作後、実イベント累計：メイジ砲2、サポ攻撃7、回復5、防護4、サポULT1、タンク結界2、網6、タンクULT2。
- タンクULT2回→追撃4回、追撃の成功impact9件。通常攻撃・死亡・復活・拠点所有権変更も継続。クラッシュなし。
- ログ：`work/ai-upgrade/server-test.log`。
- 日本語説明変更後も再コンパイル成功。

## 未検証・制約
- 緑の衝撃波の実際の迫力、初撃スタンの操作抑止、味方への完全FF、移動しながらの被弾・押し出しは手動確認が必要。
- 初撃・追撃別の実効ダメージを固定した対象で測定していない。
- 退避・分散は単純なルール。複雑な城壁、落下、段差、帰還地点判断、協調突入、全職ULTの適切さは未検証。
- メイジULT、アサシンULT、タンク薙ぎ払いのAI発動は今回のログでは未確認。
- 壁越しの視覚情報を目標選択に使わないが、既存の敵味方HUDデータと同様に仲間のHP情報は利用する。

## 試し方
更新後、テストワールドで `/sf stop` → `/sf reset` → `/start ai`。
タンクを選んで準備完了。スロット5を右クリック長押し。スロット1は通常攻撃。
単独の技検証は試合をリセットした後、`/function stateful:champion/test/enter` → `/trigger sf2_pick set 3` → `/function stateful:champion/test/targets`。再使用は `/function stateful:champion/test/cooldown`。
