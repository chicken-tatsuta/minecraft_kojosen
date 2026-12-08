execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
function stateful:test/bots_stop
tp SF0_Red 0 -60 8 0 0
tp SF0_Blue 0 -60 10 180 0
player SF0_Red look at 0 -58.4 10
team join sf0_red SF0_Red
team join sf0_red SF0_Blue
attribute SF0_Red minecraft:attack_damage base set 4
schedule function stateful:test/auto/friendly 1s replace
