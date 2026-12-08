execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
player SF0_Red spawn at -3 -60 8 facing 180 0 in minecraft:overworld in survival
player SF0_Blue spawn at 3 -60 8 facing 180 0 in minecraft:overworld in survival
schedule function stateful:test/bots_ready 2s replace
