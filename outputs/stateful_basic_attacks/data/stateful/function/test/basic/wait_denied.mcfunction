execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:test/basic/heal
tag SF3_R1 remove sf2_test
scoreboard players set SF3_R1 sf1_wait 1
sf_basic_test SF3_R1 tank SF3_B1
execute store result score #hp sfba_test run data get entity SF3_B1 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] respawn_or_idle_cast_denied PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] respawn_or_idle_cast_denied FAIL
tag SF3_R1 add sf2_test
scoreboard players set SF3_R1 sf1_wait 0
