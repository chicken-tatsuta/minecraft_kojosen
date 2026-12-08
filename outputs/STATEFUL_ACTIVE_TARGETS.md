> 撤回済み：ユーザーの意図は動く人間型PvP BOT。ゾンビ生成は削除しtargetsをプレイヤーBOTへ復元。既存sf2_aiゾンビだけreload/loadで除去。以下は旧試作の記録。

# 動く攻撃対象 2026-12-01

## 操作
テストワールドSTATEFUL_BASIC_ATTACKS_20261127、試験モード（champion/test/enter）で職を選択し、/function stateful:champion/test/targets。
前方ではなくワールド座標Z+6に、HP40・攻撃力3・移動速度0.23の敵ゾンビを1体配置。バニラAIでプレイヤーを追跡・近接攻撃。鉄兜Unbreakableで日光対策、子供化・アイテム拾いを無効化。
同コマンドで前の敵ゾンビを消して出し直す。/function stateful:champion/test/targets_stop で停止。試験退出時、および試験プレイヤー不在時は停止。試験タグ付きゾンビ以外は削除しない。旧S2_Ally/Enemyの棒立ちBOTが残っていれば、sf2_targetタグを確認して切断する。
棒立ちの味方・敵プレイヤーBOTが必要なら targets_static。味方回復・PvP専用挙動はそちらで確認。

## 制限
ゾンビはプレイヤーではないため、対人と完全に同じ耐性・ステータス・CC反応を保証しない。盾・回避・スキルを使うAIではなく、標準ゾンビの追跡・攻撃。ネイティブAIなので、凍結・拘束が本当に効くかを移動や攻撃の変化で確認できる。完全スタン機能はこの変更では実装しない。
難易度ピースフルだと敵は消える。検証ワールドでは難易度イージー以上が必要。難易度はこのfunctionでは変更しない。建築ブロックや原本statefulは変更しない。

## 保護
変更前パック・テストワールドはinstances/stateful-worldedit/backups/active-targets-20261201。

## 確認結果
Minecraft26.2/Fabric0.19.3の専用テストサーバーでfunction読み込み、HP40のゾンビ生成を確認。Z+6に配置後、AIが近づいてテストプレイヤーへ攻撃し、HPが8まで減少したことを確認（攻撃開始前のHP測定値は記録していないため総ダメージは断定しない）。targets_stop後に対象タグ付きゾンビが存在しないことを確認。試験モードでの各CC・結界・回復との全組合せやプレイヤー死亡後の再開は未検証。ログwork/active-targets/tests.log。
