execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:point/apply_config
function stateful:point/reset_all
scoreboard players set #visual sf3_rt 0
tp @a[tag=sf3_bot] 0.000 -60.000 24.000
data modify storage stateful:points config.number_bonus set value 0
function stateful:point/apply_config
tp SF3_R1 0.000 -60.000 0.000
tp SF3_R2 0.000 -60.000 0.000
tp SF3_R3 0.000 -60.000 0.000
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
execute if score point.a sf3_prog matches 7000 run say [SF3_TEST] number_bonus_disabled PASS
execute unless score point.a sf3_prog matches 7000 run say [SF3_TEST] number_bonus_disabled FAIL
data modify storage stateful:points config.number_bonus set value 1
function stateful:point/apply_config
say [SF3_SUITE] capture complete
