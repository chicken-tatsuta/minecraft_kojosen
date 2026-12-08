execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:point/apply_config
function stateful:point/reset_all
scoreboard players set #visual sf3_rt 0
tp @a[tag=sf3_bot] 0.000 -60.000 24.000
tp SF3_R1 0.000 -60.000 0.000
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
execute if score point.a sf3_prog matches 13650 run say [SF3_TEST] one_975s_not_captured PASS
execute unless score point.a sf3_prog matches 13650 run say [SF3_TEST] one_975s_not_captured FAIL
function stateful:point/sample
execute if score point.a sf3_owner matches 1 run say [SF3_TEST] one_10s_captured PASS
execute unless score point.a sf3_owner matches 1 run say [SF3_TEST] one_10s_captured FAIL
execute if score point.a sf3_prog matches 0 run say [SF3_TEST] capture_progress_reset PASS
execute unless score point.a sf3_prog matches 0 run say [SF3_TEST] capture_progress_reset FAIL
