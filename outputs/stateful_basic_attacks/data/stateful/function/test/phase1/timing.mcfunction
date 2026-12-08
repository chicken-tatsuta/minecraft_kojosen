execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
function stateful:point/mode_tdm
data modify storage stateful:config values.countdown_seconds set value 1
function stateful:game/start
schedule function stateful:test/phase1/timing_death 25t replace
