execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #blue_debt sf3_rt = #saved sf3_test run say [SF3_TEST] manual_stop_freezes_pressure PASS
execute unless score #blue_debt sf3_rt = #saved sf3_test run say [SF3_TEST] manual_stop_freezes_pressure FAIL
function stateful:game/reset
