execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
tag @s add sf0_booted
function stateful:test/setup
function stateful:test/join_red
function stateful:test/kit
function stateful:test/stats
function stateful:test/bots
