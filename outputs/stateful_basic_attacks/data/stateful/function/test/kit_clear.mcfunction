execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
clear @s *[minecraft:custom_data~{sf0:1b}]
