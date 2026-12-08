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
execute if score point.a sf3_prog matches 8500 run say [SF3_TEST] changing_count_preserves_progress PASS
execute unless score point.a sf3_prog matches 8500 run say [SF3_TEST] changing_count_preserves_progress FAIL
tp @a[tag=sf3_bot] 0.000 -60.000 24.000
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
execute if score point.a sf3_prog matches 8500 run say [SF3_TEST] empty_preserves_progress PASS
execute unless score point.a sf3_prog matches 8500 run say [SF3_TEST] empty_preserves_progress FAIL
execute if score point.a sf3_owner matches 0 run say [SF3_TEST] empty_preserves_owner PASS
execute unless score point.a sf3_owner matches 0 run say [SF3_TEST] empty_preserves_owner FAIL
tp SF3_R1 0.000 -60.000 0.000
tp SF3_B1 0.000 -60.000 0.000
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
function stateful:point/sample
execute if score point.a sf3_prog matches 8500 run say [SF3_TEST] contest_freezes_progress PASS
execute unless score point.a sf3_prog matches 8500 run say [SF3_TEST] contest_freezes_progress FAIL
execute if score point.a sf3_state matches 4 run say [SF3_TEST] contest_state PASS
execute unless score point.a sf3_state matches 4 run say [SF3_TEST] contest_state FAIL
execute if score point.a sf3_red matches 1 run say [SF3_TEST] contest_red_count PASS
execute unless score point.a sf3_red matches 1 run say [SF3_TEST] contest_red_count FAIL
execute if score point.a sf3_blue matches 1 run say [SF3_TEST] contest_blue_count PASS
execute unless score point.a sf3_blue matches 1 run say [SF3_TEST] contest_blue_count FAIL
