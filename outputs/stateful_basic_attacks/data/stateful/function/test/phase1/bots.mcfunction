execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
function stateful:point/mode_tdm
player SF1_Red spawn at -8 -60 0 facing 0 0 in minecraft:overworld in survival
player SF1_Blue spawn at 8 -60 0 facing 180 0 in minecraft:overworld in survival
schedule function stateful:test/phase1/bots_ready 1s replace
