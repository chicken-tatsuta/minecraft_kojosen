function stateful:team/check_empty
execute unless score #empty sf1_rt matches 1 run scoreboard players set #valid sf1_rt 0
execute unless entity @s[team=stateful_red] unless entity @s[team=stateful_blue] run scoreboard players set #valid sf1_rt 0
function stateful:champion/common/validate
