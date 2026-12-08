execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[tag=sf1_enrolled] run return fail
function stateful:champion/common/reset_choice
function stateful:session/restore_mode
team leave @s
tag @s remove sf1_enrolled
scoreboard players set @s sf1_side 0
