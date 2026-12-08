execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #test sf1_cfg matches 1 run return fail
execute unless score #state sf1_rt matches 3 run return fail
execute unless entity @s[tag=sf1_active] run return fail
scoreboard players add @s sf1_dead 1
