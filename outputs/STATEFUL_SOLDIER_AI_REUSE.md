# Soldier MODのAI流用調査

2026-12-07。実際のローカルソースを確認。MOD導入やワールド変更は行っていない。

## 確認した場所
/Users/motok/Documents/soldier mod
Forge1.20.1-47.4.0 / Java17。STATEFULはFabric26.2 / Java25なのでjarを直接導入できない。

## 実装上の根拠
- SoldierEntity.java はPathfinderMob継承。MeleeAttackGoal、NearestAttackableTargetGoal、FollowCommander、AttackMove、DefendAreaを組み合わせる。
- SoldierAttackMoveGoal.java は攻撃命令と目的地の到着判定を行い、getNavigation().moveToへ経路計算を委譲。独自A*実装ではない。
- SoldierDefendAreaGoal.java は敵不在時に指定半径の外なら防衛地点へ帰還。
- SoldierFollowCommanderGoal.java は指揮官追従。
- ArcherEntity.java はRangedBowAttackGoalベースの間合い・弓攻撃。遠距離職の判断の参考になる。
- TeamCombatHelper.java はSiegeSavedData独自陣営。STATEFUL側のバニラteam/EntityRelationsへ置換する。
- SoldierTerrainHandler.java は行き詰まり判定後にdestroyBlockや丸石設置を行う。STATEFULでは地形変更機能を流用しない。
- 現在のCarpet EntityPlayerActionPackには前進、注視、ジャンプ、USE等の入力経路が存在。プレイヤーBOTへ行動を与える入口として使える。

## 流用の境界
移植対象は索敵・優先順位・追跡/防衛/移動の判断・再計算や行き詰まり検知の考え方。Mob専用GoalやNavigationをServerPlayerへ直接付けることはできない。26.2に対応した経路探索と、経路点をプレイヤー入力へ変換するアダプターが別途必要。CC検証のため、テレポートで毎tick追従させず、通常の移動入力を使う。
キャラの攻撃はvanilla attackではなくSTATEFULのホットバー/Spell Engineの使用入力を通す。これによりCD・敵味方判定・スキル制限・ダメージ帰属の既存処理を維持する。

## 実装順序案
1. 人間と混在できるCarpetプレイヤーBOTの追加/削除/編成、識別タグ、職選択。
2. 敵探索、経路点追従、段差ジャンプ、通常攻撃。
3. 職別間合い、通常スキルとウルトの判断、回復対象選択。
4. A/Bの攻撃・防衛、経路不成立時の待機/再探索。

## 未検証
新しいプレイヤー経路探索は未実装。城壁・階段・橋・梯子・水・ジャンプ必須の地形での移動、CC中の入力停止、戦闘/復活/再接続は実機検証が必要。「旧MODにAIがある」だけで動作済みとは扱わない。
