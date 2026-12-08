# スキルテンポ調整 2026-12-01

通常スキルCD3〜9秒、ウルトCD30〜45秒。基準詠唱や通常攻撃間隔は維持。

|職|キー|旧CD秒|新CD秒|
|---|---|---:|---:|
|assassin|strike|10|6|
|assassin|blink|8|5|
|assassin|escape|8|8|
|assassin|ultimate|30|35|
|mage|bolt|6|6|
|mage|explosion|8|7|
|mage|root|12|9|
|mage|ultimate|30|45|
|tank|sweep|5|5|
|tank|net|10|7|
|tank|guard|18|9|
|tank|ultimate|30|40|
|support|bolt|3|3|
|support|heal|5|4|
|support|protect|12|7|
|support|ultimate|30|40|

## ウルト強化
- アサシン：6連撃のdamage_bonusを−0.35から0へ。基礎攻撃力6なら1撃3.9→6、全段基準23.4→36（防御・充填・会心前）。
- メイジ：隕石1発の係数2→2.6。火属性6なら基準12→15.6。12発・散布範囲を維持。全弾命中を仮定した実効総ダメージではない。
- タンク：氷属性ダメージ係数0.2→2。基礎3なら0.6→6。凍結3→4秒。対象HP制限や凍結仕様は従来どおり。
- サポート：追加HP20と減衰ルールを維持し、範囲内の対象へ即時回復1×回復力を追加。基礎6なら6、ウルト後バフとの処理順により実値は要確認。

## 反映と検証
テストワールドSTATEFUL_BASIC_ATTACKS_20261127へ配置。原本statefulと第三者MODは変更なし。Minecraftを再起動しワールドへ入り、職を選び直す。JSON構文・16スキルのCD範囲は検査済み。新数値での実発動・全段ダメージ・範囲回復・拘束連鎖・6人対戦は未検証。基準値と実測値を混同しない。
旧パック・テストワールドはinstances/stateful-worldedit/backups/skill-tempo-20261201。
