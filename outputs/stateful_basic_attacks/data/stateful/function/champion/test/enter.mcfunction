execute unless score #guard_loaded sfba_rt matches 1 run return fail
execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
execute if entity @s[tag=sf2_test] run return fail
execute unless entity @s[team=] unless entity @s[team=stateful_red] unless entity @s[team=stateful_blue] run return fail
function stateful:team/check_empty
execute unless score #empty sf1_rt matches 1 run return fail
execute if data entity @s active_effects[0] run return fail
execute store result score @s sf2_mode run data get entity @s playerGameType
scoreboard players set @s sf2_team 0
execute if entity @s[team=stateful_red] run scoreboard players set @s sf2_team 1
execute if entity @s[team=stateful_blue] run scoreboard players set @s sf2_team 2
tag @s add sf2_test
team join stateful_red @s
gamemode adventure @s
execute if score @s sf2_role matches 1..4 run function stateful:champion/test/apply
tellraw @s {"text":"試験モード: /trigger sf2_pick set 1〜4 で自由に変更。終了は champion/test/exit。","color":"green"}
