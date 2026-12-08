# STATEFUL 2拠点ルール更新（2026-12-01）

3vs3、A/Bの2拠点。初期チケット100、死亡ペナルティ2。各所有拠点は5秒ごとに敵チケットを1減らす。2拠点なら2、1対1なら双方1。復活8秒・試合20分・占領10/7/5秒は維持。

## 使用方法
Minecraftを再起動し、テストワールド STATEFUL_BASIC_ATTACKS_20261127 を開く。進行中の試合は game/stop → game/reset、その後 /reload。IDLEで一度だけ新設定へ移行する。原本statefulは変更していない。

/function stateful:field/point/a/set と b/set で現在位置を登録。Cは試合とHUDから除外し、既存の保存座標は保持。game/startで開始。既存のチャンピオン・戦闘処理は維持。

## 計算と設定
5tickごとに敵の所有数×5を圧力として蓄積し、100tickごとに整数分をチケットへ反映。端数は次回へ持ち越す。占領切り替えでタイマーや蓄積をリセットしない。双方の死亡・圧力を既存のdeltaへ加算し、共通の勝敗判定を使用。
stateful:config values.tickets=100、death_penalty=2。stateful:points config.bleed_interval_ticks=100、bleed_amount=1（IDLEでpoint/config/setを使用）。間隔は5の倍数。旧bleed_two/three設定は使用しない。

## 変更箇所
config/defaults・two_points、game/start、point/defaults・load・apply_config・bleed・settle・bleed_red/blue・reset_all、C管理コマンド、Phase3 BOT登録、HUD MatchHud/HudServer/Preview。HUD 0.2.0+26.2へ更新。TEAM WIPE文字の既存ソースのコンパイルエラーもcopy()追加で修正。

## 検証
Minecraft26.2/Fabric0.19.3専用テストサーバーの起動、データパック読み込み、保存設定tickets100/death_penalty2、有効IDがA/Bのみになる移行を実行確認。HUDはコンパイル成功。原本statefulの全ファイルSHA256一致を確認。
圧力の実行テストはコマンド投入失敗により未完了。6BOT対戦、5秒間隔の実測、死亡と圧力の同時減算、連戦、クライアントの新HUD描画は未検証。成功扱いしていない。

## バックアップ
~/Library/Application Support/minecraft/instances/stateful-worldedit/backups/two-points-20261201 に変更前パック・テストワールド・HUDソース・旧HUD jarを保存。
