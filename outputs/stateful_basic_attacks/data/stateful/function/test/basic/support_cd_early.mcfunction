execute unless data storage stateful:lab {allowed:1b} run return fail
sf_basic_test SF3_R1 support SF3_B1
execute store result score #casts sfba_test run sf_basic_test SF3_R1 casts SF3_B1
execute if score #casts sfba_test matches 1 run say [SFBA_TEST] support_13tick_denied PASS
execute unless score #casts sfba_test matches 1 run say [SFBA_TEST] support_13tick_denied FAIL
