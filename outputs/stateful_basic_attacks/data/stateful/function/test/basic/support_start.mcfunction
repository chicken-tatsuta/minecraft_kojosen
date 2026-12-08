execute unless data storage stateful:lab {allowed:1b} run return fail
sf_basic_test SF3_R1 support SF3_B1
execute store result score #hp sfba_test run data get entity SF3_B1 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] support_no_instant_hit PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] support_no_instant_hit FAIL
execute store result score #casts sfba_test run sf_basic_test SF3_R1 casts SF3_B1
execute if score #casts sfba_test matches 1 run say [SFBA_TEST] support_cast_launched PASS
execute unless score #casts sfba_test matches 1 run say [SFBA_TEST] support_cast_launched FAIL
