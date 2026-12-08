execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #red_debt sf3_rt = #saved sf3_test run say [SF3_TEST] finished_stops_bleed PASS
execute unless score #red_debt sf3_rt = #saved sf3_test run say [SF3_TEST] finished_stops_bleed FAIL
execute unless entity @e[tag=sf3_display] run say [SF3_TEST] finished_removes_displays PASS
execute if entity @e[tag=sf3_display] run say [SF3_TEST] finished_removes_displays FAIL
function stateful:game/reset
execute if score point.a sf3_owner matches 0 run say [SF3_TEST] reset_neutral_owner PASS
execute unless score point.a sf3_owner matches 0 run say [SF3_TEST] reset_neutral_owner FAIL
execute if score point.a sf3_prog matches 0 run say [SF3_TEST] reset_zero_progress PASS
execute unless score point.a sf3_prog matches 0 run say [SF3_TEST] reset_zero_progress FAIL
execute if score #red_debt sf3_rt matches 0 run say [SF3_TEST] reset_zero_debt PASS
execute unless score #red_debt sf3_rt matches 0 run say [SF3_TEST] reset_zero_debt FAIL
execute if data storage stateful:points points.a{registered:1,x:0.0d,y:-60.0d,z:0.0d} run say [SF3_TEST] reset_keeps_coordinates PASS
execute unless data storage stateful:points points.a{registered:1,x:0.0d,y:-60.0d,z:0.0d} run say [SF3_TEST] reset_keeps_coordinates FAIL
