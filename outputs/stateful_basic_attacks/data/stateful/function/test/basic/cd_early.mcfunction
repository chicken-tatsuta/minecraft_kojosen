execute unless data storage stateful:lab {allowed:1b} run return fail
sf_basic_test SF3_R1 assassin SF3_B1
execute store result score #casts sfba_test run sf_basic_test SF3_R1 casts SF3_B1
execute if score #casts sfba_test matches 1 run say [SFBA_TEST] assassin_8tick_recast_denied PASS
execute unless score #casts sfba_test matches 1 run say [SFBA_TEST] assassin_8tick_recast_denied FAIL
