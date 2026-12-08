# STATEFUL 使用者を追跡する継続ダメージ

2026-11-30。補助MOD `stateful-basic-guard 0.5.0+26.2`。ボス討伐判定の準備として、STATEFUL自身の炎上・毒を使用者付きの周期ダメージへ変更する。ボス本体・出現タイマー・討伐報酬はまだ実装していない。

## 判定ルール

- 付与時に使用者UUID、対象UUID、元スキルID、種類、陣営、職/試合世代を記録する。
- ダメージの各回で、記録したプレイヤーをnative DamageSourceの使用者として渡す。
- 致死ダメージの使用者が分かれば、その使用者の陣営が候補となる。「直前に殴った人」を代わりに使わない。
- 同一対象・同一種類は1本。後から正常に付与した使用者へ上書きし、持続時間も更新する。弱い効果の再付与もこのルールに従う。
- 次のダメージ時刻は先延ばししない。何度も付け直すことで永遠にダメージが発生しない状態を防ぐ。
- 炎上と毒は別々に併存。各ダメージを実際に与えた使用者を個別に保持する。
- 同じtickに複数のDoTが当たる場合もサーバーで順に処理され、実際に倒した一撃の使用者だけが致死ダメージ元となる。
- 使用者の切断/不在、職支給世代変更、チーム変更、試合終了・世代変更、対象死亡・消滅で無効化。味方へ変わった対象へのダメージも停止。
- 生存しているプレイヤーによる新規付与だけを許可する。使用者が死亡しても、同一プレイヤーが接続したままで職支給世代が変わらない間は既存DoTが継続し得る。復活・再支給による世代変更では解除する。

## 既存スキルへの適用範囲

現行チャンピオンの20攻撃・スキルにはFIRE/バニラ毒のアクションがなかったため、検証用 `stateful:fire` と `stateful:poison` の2つを切り替えた。第三者MODの全スキルを自動的に書き換えるものではない。新しいSTATEFULスキルはこのCustomImpactを使えば同じ判定を利用できる。

|効果|標準試験値|ダメージの学校|
|---|---|---|
|炎上|5秒、20tickごとに基準1HP|spell_power:fire|
|毒|8秒、25tickごとに基準1HP（amplifier0）|spell_power:arcane|

毒の間隔はmax(1,25 >> min(amplifier,4))tick。付与スキルのduration、amplifierを読む。炎上は水中に入ると解除し、耐火エンティティへの付与を拒否する。ダメージ量・KBは `data/stateful/spell/dot/{burn,poison}_tick.json` から変更できる。contextのSpell Powerは1・会心なしを渡すため、この初期値では装備魔力に比例しない。対象の防御・耐性・バリア等はnativeのDAMAGE処理に従う。KBは0、無敵時間を迂回して他の攻撃との同時命中を阻害しない。

**独自の毒は致死になる。バニラの毒の「HP1で止まる」仕様は再現しない。** 毒はバニラのpoison状態効果とは別処理なので、各種Mobのバニラ毒免疫も自動的には引き継がない。ボスの耐性は今後明示する必要がある。

## 二重ダメージの防止

元スキルのアクションをFIRE/STATUS_EFFECTからCUSTOMへ変更し、バニラのFire tickやpoison効果を付与しない。火・緑のパーティクルで見た目を出す。残したaction.fire / action.status_effectのデータは持続時間等の設定として読むだけ。溶岩など、本物の環境による炎上を勝手に消したり、使用者付きに変えたりしない。

他のMODや環境が与えるバニラ毒・炎上は依然として別物。今回の仕組みで自動的に正しい所有者が取れるとは扱わない。匿名の環境ダメージで倒れたときは、追跡中の別のDoTや直近の攻撃者へ報酬を付け替えない。

## APIと将来のボス連携

`AttributedDots.java` がCustomImpact `stateful:dot/burn` と `stateful:dot/poison` を登録。各周期ではnative `SpellImpacts.performImpacts` と、使用者を持つSpell PowerのDamageSourceを使う。EntityRelationsによる敵味方判定を付与時・ダメージ時の両方で確認する。

ボスのAFTER_DEATH処理は、まず `source.getEntity()` のプレイヤーを確認すれば致死ダメージの使用者を取得できる。DoTの元スキルまで必要なら、死亡イベントの最中に以下を呼ぶ。

```java
AttributedDots.resolveFatal(victim, source)
// Optional<Attribution>:
// attacker UUID / target UUID / originalSkill / kind / team
```

このAPIは実際のDoTダメージ呼び出し中だけ有効で、対象とnative DamageSourceの使用者UUIDが一致する場合だけ返す。通常攻撃・環境ダメージ・別の反撃による死亡はこの情報を流用しない。発生中の情報はfinallyで必ず解除する。監査用に `[STATEFUL_DOT_KILL]` をサーバーログへ記録する。報酬配布そのものは今後のボスシステム側で行う。

未対応：召喚物から直接呼ばれたCustomImpactの所有者解決。現実装はプレイヤー使用者を要求する。召喚物にDoTを使わせるときは、その所有者を明示的に渡す拡張が必要。

## 管理・手動試験

原本statefulを使わず、許可済みのテストワールドで実行する。

```mcfunction
/function stateful:champion/test/enter
/function stateful:test/dot/targets
/function stateful:test/dot/burn
/function stateful:test/dot/poison
/function stateful:test/dot/clear
/function stateful:test/dot/cleanup
```

targetsは目前5ブロックに専用タグのNoAIハスクを置く。burn/poisonは16ブロック以内の最寄りの専用対象へ、nativeのimpact経路で効果を付与する。これは帰属の検証用であり、チャンピオンの配布装備は増やさない。clear/cleanupは32ブロック以内の専用タグだけを対象にする。killによるcleanupは討伐のラストヒット試験には使わない。

管理者用：`/stateful_dot status`、`/stateful_dot clear <対象>`。`apply <使用者> <対象> burn|poison` は許可済み試験プレイヤー・待機状態だけのテスト用。一般プレイヤーには権限を渡さない。

独自DoTは `/effect clear` だけでは解除できない。試験解除や将来の解除スキルは `clearTarget(UUID)` または管理コマンドを使う。champion/clearにも解除を追加した。無関係な状態効果は削除しない。

## 変更ファイル

- BasicGuard初期化、AttributedDots.java、補助MOD0.5.0
- data/stateful/spell/{fire,poison}.json
- data/stateful/spell/dot/{burn,poison}_tick.json
- data/stateful/function/champion/clear.mcfunction
- data/stateful/function/test/dot/*.mcfunction
- 配布zip・ソースzip

Minecraft26.2/Fabric0.19.3、第三者jar、WorldEdit、原本ワールドは維持。private probe MODはユーザー環境へ導入しない。

## 試験結果・未検証

実行結果を確定後に追記。既存ウルト・通常攻撃の処理は変更しない。6人実戦、複数ディメンション、実プレイヤーの途中切断・再接続、各耐性/免疫との全組合せ、ボス報酬との統合は別途検証が必要。サーバー再起動ではDoTを持ち越さない。


## 実行した検証

Minecraft26.2/Fabric0.19.3の別ローカルサーバーで、赤/青のCarpetプレイヤーBOTと専用ハスクを使用。以下をサーバーの実HP・実DamageSource・AFTER_DEATHイベントから確認した。

- 炎上1回で10→9HP。バニラのFire timerは開始せず、二重ダメージなし。
- 赤の炎上と青の毒が併存：赤の炎上で1.5→0.5、青の毒で死亡。native使用者は青、元スキルstateful:poison。
- 赤の炎上を5tick後に青が上書き：初回20tick時点で青の炎上が致死。native使用者は青、元スキルstateful:fire。上書きで次のダメージ時刻を先延ばししない。
- 赤の毒だけで致死：native使用者は赤。バニラ毒と異なり独自毒は致死になる。
- 赤の炎上が付いた対象を環境ダメージで倒す：native使用者なし、DoT帰属APIもempty。赤へ付け替えない。
- 味方への付与拒否・HP不変、付与後に同じチームになった場合も停止。
- 明示解除と試合終了状態でダメージ停止。
- 5秒の炎上5回と8秒の毒6回の合計11HPだけ減り、自然終了後のactive記録は0。

最初の単発ダメージ試験で、cleanupの/killにも「赤が倒す」と誤った期待タグを付けていたため1件FAILが出た。これは実DoTの致死ではない。cleanupの期待を「使用者なし」へ修正して再試験し、PASSを確認した。致死DoTのnative使用者チェックと環境ダメージの無帰属チェックは独立して成功している。

証跡：work/attributed-dots/tests.log と results.json。最終の検査結果は全項目PASS。これらはテストMobでの帰属検証であり、未実装のボスや報酬配布を成功扱いしない。

## 導入とバックアップ

同じテストワールド STATEFUL_BASIC_ATTACKS_20261127 のパックを更新し、補助MODを0.5.0+26.2へ置換。Minecraftの再起動が必要。原本statefulと第三者jarのハッシュ不変を確認した。既存4職の攻撃・ウルトの威力やCDは変更していない。

バックアップ：
/Users/motok/Library/Application Support/minecraft/instances/stateful-worldedit/backups/attributed-dots-20261130-161930
