execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score point.a sf3_prog matches 13650 run say [SF3_TEST] real_tick_195_progress PASS
execute unless score point.a sf3_prog matches 13650 run say [SF3_TEST] real_tick_195_progress FAIL
execute if score point.a sf3_owner matches 0 run say [SF3_TEST] real_tick_195_neutral PASS
execute unless score point.a sf3_owner matches 0 run say [SF3_TEST] real_tick_195_neutral FAIL
