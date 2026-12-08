# 近接判定の調整 2026-12-01

アサシン通常攻撃：射程3→3.5、AIM→前方80度のAREA、対象上限1、上下倍率0.65。追撃も3.5、同じ相手が生存・視線内・距離内なら発生。背面の敵や壁越しを対象にしない標準AREA判定を使用。
アサシンウルト：射程3.5、6段のhitbox高さ0.2→1、幅1.25、前方120度、roll0。自動追従・対象固定は追加していない。
タンク通常攻撃：射程4維持、角度120→150、上下倍率0.5→0.75。
タンク薙ぎ払い：射程4、hitbox高さ1・幅1.25・前方180度・roll0。
火力・CD・移動速度は今回変更しない。既存の標準近接/AREAの障害物判定と敵味方判定を使用。

## テスト場所と操作
起動設定stateful - WorldEdit、ワールドSTATEFUL_BASIC_ATTACKS_20261127。Minecraft再起動後に入る。原本statefulは使わない。
/function stateful:champion/test/enter
/trigger sf2_pick set 1
/function stateful:champion/test/targets
スロット1を右クリック長押し。敵を照準の少し左右にずらし、3〜3.5ブロックから双刃を試す。隣の味方に当たらないことも確認。スロット5で6連撃を試す。
/function stateful:champion/test/cooldown で再試行。
/trigger sf2_pick set 3 でタンクへ変更し、スロット1の通常攻撃とスロット2の薙ぎ払いを試す。複数の敵、近すぎる敵、上下1ブロック程度の段差、壁越し、背面を確認。BOTが消えたらtargetsを再実行。

## 検証範囲
補助MODコンパイル成功。実機の命中率・操作感・FF・連撃・段差・壁越しは手動検証待ち。標準AREAソース上では距離・角度・障害物を判定していることを確認。推測を実測成功扱いしない。
原本statefulは変更しない。旧パック・テストワールド・補助jarはinstances/stateful-worldedit/backups/melee-hitbox-20261201に保存。

Minecraft26.2/Fabric0.19.3専用テストサーバーで起動・スキル読み込みまで確認済み。
