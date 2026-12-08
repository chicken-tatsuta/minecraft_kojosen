execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[team=] unless entity @s[team=sf0_red] unless entity @s[team=sf0_blue] run return fail
team join sf0_blue @s
tag @s add sf0
tag @s add sf0_human
