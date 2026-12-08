# 帰還する投刃・試作

2026-12-01。まずアサシンの離脱加速（スロット4 / escape ID維持）を帰還する投刃へ置換。他職の新技と影残しはまだ未実装。

## 操作
Minecraftを再起動しSTATEFUL_BASIC_ATTACKS_20261127へ入る。/function stateful:champion/test/enter → /trigger sf2_pick set 1 → /function stateful:champion/test/targets。スロット4を右クリック。前方へ投げ、横に動く／影襲で転移して帰り道を変える。

## 仕様
CD8秒・即時・消費なし。毎tick0.8ブロック、15tickで帰還開始（行き最大約12ブロック）。帰りは現在の使用者の目の高さを追う。各対象は行きと帰りに各1回まで。ヒット用JSONはphysical_melee×0.6666667で、基礎攻撃力6なら各4、往復8（防御・会心前）。bypass_iframesで標準無敵時間の影響を除く。敵対判定にEntityRelations、実際のダメージにSpellImpactsを使用。味方は対象外。
壁に当たれば帰還開始、帰りに壁へ当たると消滅。4秒寿命。死亡・観戦・職変更世代・試合世代・切断・ディメンション移動・戦闘不可で中止。持ち替えは帰還を止めない。
見た目は現段階ではcrit/end_rodの軌跡。刃の回転モデルと専用効果音は未実装。

## 構成
既存の独自補助MODにReturningBlade.javaを追加。独自移動処理を標準JSONだけで表現せず、CUSTOM handler stateful:returning_bladeで発射。spell/champion/assassin/escape.json、spell/combat/returning_blade_hit.json、アイテム名・翻訳を更新。既存第三者MODのjarは変更しない。原本statefulは変更しない。

## 確認
Java25コンパイル、Minecraft26.2/Fabric0.19.3の専用テストサーバー起動、スキルJSON読み込みを確認。実発動・往復命中数・FF・ダメージ・軌道・高速転移時の挙動は未検証。完了扱いせずゲーム内確認が必要。
変更前テストワールドと補助jarはinstances/stateful-worldedit/backups/returning-blade-20261201、ソースと旧JSONはwork/boomerangへ保存。
