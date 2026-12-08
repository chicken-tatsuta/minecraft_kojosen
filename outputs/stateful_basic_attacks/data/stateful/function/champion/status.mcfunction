tellraw @s [{"text":"Champion ID="},{"score":{"name":"@s","objective":"sf2_role"}},{"text":" (1 Assassin / 2 Mage / 3 Tank / 4 Support). /trigger sf2_pick set <1-4>"}]
execute if score @s sf2_role matches 1 run tellraw @s {"text":"アサシン: 疾風斬り / 影渡り / 離脱加速 / 六連閃"}
execute if score @s sf2_role matches 2 run tellraw @s {"text":"メイジ: 魔力弾 / 魔力爆発 / 氷縛 / 流星"}
execute if score @s sf2_role matches 3 run tellraw @s {"text":"タンク: 薙ぎ払い / 捕縛網 / 堅守 / 氷結領域"}
execute if score @s sf2_role matches 4 run tellraw @s {"text":"サポート: 護身弾 / 応急治療 / 守護の祝福 / 救済の環"}
