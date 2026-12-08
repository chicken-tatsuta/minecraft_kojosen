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
tp @a[tag=sf3_bot] 0.000 -60.000 24.000
tp SF3_B1 0.000 -60.000 0.000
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
execute if score point.a sf3_prog matches -3500 run say [SF3_TEST] opposite_reverses_progress PASS
execute unless score point.a sf3_prog matches -3500 run say [SF3_TEST] opposite_reverses_progress FAIL
execute if data storage stateful:points points.a{capturing:"BLUE"} run say [SF3_TEST] capturing_team_blue PASS
execute unless data storage stateful:points points.a{capturing:"BLUE"} run say [SF3_TEST] capturing_team_blue FAIL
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
execute if score point.a sf3_owner matches 2 run say [SF3_TEST] blue_finishes_neutral PASS
execute unless score point.a sf3_owner matches 2 run say [SF3_TEST] blue_finishes_neutral FAIL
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
execute if score point.a sf3_owner matches 2 run say [SF3_TEST] owner_retained_until_full_capture PASS
execute unless score point.a sf3_owner matches 2 run say [SF3_TEST] owner_retained_until_full_capture FAIL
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
execute if score point.a sf3_owner matches 1 run say [SF3_TEST] enemy_point_recaptured PASS
execute unless score point.a sf3_owner matches 1 run say [SF3_TEST] enemy_point_recaptured FAIL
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
execute if score point.a sf3_prog matches 0 run say [SF3_TEST] own_point_no_recapture PASS
execute unless score point.a sf3_prog matches 0 run say [SF3_TEST] own_point_no_recapture FAIL
