execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[tag=sf2_test] run return fail
function stateful:champion/common/reset_choice
effect clear @s
spell_cooldown clear @s
execute if score @s sf2_team matches 0 run team leave @s
execute if score @s sf2_team matches 1 run team join stateful_red @s
execute if score @s sf2_team matches 2 run team join stateful_blue @s
execute if score @s sf2_mode matches 0 run gamemode survival @s
execute if score @s sf2_mode matches 1 run gamemode creative @s
execute if score @s sf2_mode matches 2 run gamemode adventure @s
execute if score @s sf2_mode matches 3 run gamemode spectator @s
tag @s remove sf2_test
function stateful:champion/test/targets_stop
