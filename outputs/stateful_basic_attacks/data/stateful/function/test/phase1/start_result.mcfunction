execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #state sf1_rt matches 3 run say [SF1_TEST] BOOT RUNNING PASS
execute unless score #state sf1_rt matches 3 run say [SF1_TEST] BOOT RUNNING FAIL
function stateful:game/status
data get storage stateful:game roster
execute if score #state sf1_rt matches 3 run function stateful:test/phase1/run_suite
