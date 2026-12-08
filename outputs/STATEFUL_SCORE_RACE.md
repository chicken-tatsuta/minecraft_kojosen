# STATEFUL 100点先取（2026-12-01）

0点開始、100点先取、制限時間300秒。時間切れは高得点側勝利、同点は引き分け。同じtickに双方100点なら引き分け。
A/B所有1拠点につき5秒ごとに自軍+1。敵の死亡は自軍+2（環境死も相手陣営へ加点）。8秒復活など既存仕様は維持。最終ボスと攻城バフは未実装。

## 使用
Minecraft再起動後、STATEFUL_BASIC_ATTACKS_20261127を開く。試合中なら game/stop → game/reset → /reload。その後通常のgame/start。設定移行はIDLEまたは次の開始時に一度だけ実施。途中の減点式試合を加点式へ継続しないこと。

## 設定
storage stateful:config values.tickets は勝利目標点（内部互換名）、time_secondsは300、death_penaltyは敵への死亡時加点2。IDLEで変更しconfig/apply。scoreboard sf1_ticketsは互換性のため名前を維持し表示名をScoreへ変更。
拠点の端数蓄積・5秒周期は維持。HUDは得点表示へ変更し80点到達時に従来の警告イベントを送信（警告文言の再設計は今後）。

## 検証
26.2専用テストサーバーでロード成功、保存設定100/300/2、占領2対1の100tick相当20回のbleed呼出しでRED+2/BLUE+1、双方100点の勝敗判定が引き分け、resetでIDLEを確認。HUDコンパイル成功。
実際の5分間通し試合・死亡復活での得点・6人対戦・クライアントHUD描画は未検証。勝敗判定テストはスコア直接設定によるもの。

## 保護
原本statefulには配置していない。変更前パックとテストワールドはinstances/stateful-worldedit/backups/score-race-20261201に保存。MODバージョンや既存戦闘スキルは変更していない。
