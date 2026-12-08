execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:test/basic/heal
execute as SF3_R1 run function stateful:champion/select/assassin
sf_basic_test SF3_R1 assassin SF3_B1
execute store result score #hp sfba_test run data get entity SF3_B1 Health 100
execute if score #hp sfba_test matches 9900 run say [SFBA_TEST] assassin_first_hit_1 PASS
execute unless score #hp sfba_test matches 9900 run say [SFBA_TEST] assassin_first_hit_1 FAIL
execute store result score #hp sfba_test run data get entity SF3_B2 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] assassin_single_target PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] assassin_single_target FAIL
sf_basic_test SF3_R1 assassin SF3_B1
execute store result score #casts sfba_test run sf_basic_test SF3_R1 casts SF3_B1
execute if score #casts sfba_test matches 1 run say [SFBA_TEST] same_tick_spam_denied PASS
execute unless score #casts sfba_test matches 1 run say [SFBA_TEST] same_tick_spam_denied FAIL
