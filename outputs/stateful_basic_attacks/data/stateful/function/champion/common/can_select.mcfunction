scoreboard players set #can_select sf2_rt 1
execute unless score #state sf1_rt matches 0 run scoreboard players set #can_select sf2_rt 0
execute unless entity @s[tag=sf1_enrolled] unless entity @s[tag=sf2_test] run scoreboard players set #can_select sf2_rt 0
execute unless score #can_select sf2_rt matches 1 run tellraw @s {"text":"待機中にチームへ参加してから選択してください。試合中は変更できません。","color":"red"}
execute if score #phase sfui_rt matches 1 if score @s sfui_ready matches 1 run scoreboard players set #can_select sf2_rt 0
