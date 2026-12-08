execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[tag=sf2_test] run return fail
function stateful:champion/test/targets_stop
execute at @s positioned ~-3 ~ ~8 run player S2_Ally spawn
execute at @s positioned ~3 ~ ~8 run player S2_Enemy spawn
schedule function stateful:champion/test/targets_ready 2s replace
