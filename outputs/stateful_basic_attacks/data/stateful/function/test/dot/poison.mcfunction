execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[tag=sf2_test] run return fail
execute at @s run stateful_dot apply @s @e[type=minecraft:husk,tag=sf_dot_dummy,sort=nearest,limit=1,distance=..16] poison
