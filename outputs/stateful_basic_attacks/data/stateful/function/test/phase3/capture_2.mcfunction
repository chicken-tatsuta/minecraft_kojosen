execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:point/apply_config
function stateful:point/reset_all
scoreboard players set #visual sf3_rt 0
tp @a[tag=sf3_bot] 0.000 -60.000 24.000
tp SF3_R1 0.000 -60.000 0.000
tp SF3_R2 0.000 -60.000 0.000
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
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
execute if score point.a sf3_prog matches 13500 run say [SF3_TEST] two_675s_not_captured PASS
execute unless score point.a sf3_prog matches 13500 run say [SF3_TEST] two_675s_not_captured FAIL
function stateful:point/sample
execute if score point.a sf3_owner matches 1 run say [SF3_TEST] two_7s_captured PASS
execute unless score point.a sf3_owner matches 1 run say [SF3_TEST] two_7s_captured FAIL
