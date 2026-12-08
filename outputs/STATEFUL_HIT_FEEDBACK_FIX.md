# 命中・HUD修正 2026-12-01

## 投刃
テスト用sf2_targetプレイヤーBOTがcanFight判定で除外されていた。発射者がsf2_testのときのみ、sf2_targetも対象として許可。味方判定と試合中の参加者制限は維持。成功時だけ各経路の命中済みに登録。行き／帰りHITのactionbarと異なる音を追加。
専用サーバーのコンソール限定sf_blade_probe（#test sfba_rt=1必須）で本体のCUSTOM handlerを直接実行。敵BOTへ往路4・復路4、HP40→36→32をログ確認。同チームではHP40維持。実アイテム右クリック経由・移動中・壁際の全挙動は未検証。

## 六連閃
AFTER_DAMAGEで実際にダメージが通った時のみ、対象別の命中数を表示し音程を上げる。空振りでは増えない。次の同ウルト発動でリセット。6発が確実に命中するような追従機能は未追加。表示はactionbarで、既存の復活などの表示と競合する可能性がある。コンパイル確認済み、6連撃の実ゲーム表示は未検証。

## 静かなHUD
下左の自分の名前・HPパネル削除。味方一覧からも自分を除外。背景アルファを約0.9から0.33〜0.44へ下げ、枠線も薄くする。文字の読みやすさとCD中の暗幕は維持。
Phaseロードログ、死亡等のSTATEFUL_EVENT、STATEFUL_BLEED、SF2_CASTのsayを#verbose sfba_rt=1時のみ出す。エラー・操作案内・勝敗のtitleは維持。一般チャット全体を隠すものではない。

## 適用
Minecraftを再起動、STATEFUL_BASIC_ATTACKS_20261127で職を選び直す。原本statefulは未変更。変更前テストワールドと導入jarはinstances/stateful-worldedit/backups/quiet-hud-blade-fix-20261201。
