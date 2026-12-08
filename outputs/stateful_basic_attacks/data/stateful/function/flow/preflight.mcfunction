function stateful:team/check_empty
execute unless score #empty sf1_rt matches 1 run scoreboard players set #valid sfui_rt 0
execute if entity @s[tag=sf2_test] run scoreboard players set #valid sfui_rt 0
execute if data entity @s active_effects[0] run scoreboard players set #valid sfui_rt 0
execute unless entity @s[team=] unless entity @s[team=stateful_red] unless entity @s[team=stateful_blue] run scoreboard players set #valid sfui_rt 0
