execute if entity @s[tag=sf1_enrolled] run return 1
execute unless entity @s[team=] run return fail
function stateful:team/check_empty
execute unless score #empty sf1_rt matches 1 run return fail
execute if data entity @s active_effects[0] run return fail
execute store result score @s sf1_mode run data get entity @s playerGameType
tag @s add sf1_enrolled
return 1
