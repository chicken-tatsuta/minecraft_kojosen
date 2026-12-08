execute unless score #state sf1_rt matches 0 run return fail
execute if entity @s[team=stateful_red] run return run function stateful:team/join_blue
execute if entity @s[team=stateful_blue] run return run function stateful:team/join_red
