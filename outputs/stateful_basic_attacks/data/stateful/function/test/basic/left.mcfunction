execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:test/basic/heal
sf_basic_test SF3_R1 left SF3_B1
execute store result score #hp sfba_test run data get entity SF3_B1 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] left_click_does_zero_damage PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] left_click_does_zero_damage FAIL
