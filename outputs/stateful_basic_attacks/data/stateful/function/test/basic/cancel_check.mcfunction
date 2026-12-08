execute unless data storage stateful:lab {allowed:1b} run return fail
execute store result score #hp sfba_test run data get entity SF3_B1 Health 100
execute if score #hp sfba_test matches 9900 run say [SFBA_TEST] assassin_switch_cancels_second PASS
execute unless score #hp sfba_test matches 9900 run say [SFBA_TEST] assassin_switch_cancels_second FAIL
player SF3_R1 hotbar 1
