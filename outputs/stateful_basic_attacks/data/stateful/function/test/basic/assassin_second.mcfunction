execute unless data storage stateful:lab {allowed:1b} run return fail
execute store result score #hp sfba_test run data get entity SF3_B1 Health 100
execute if score #hp sfba_test matches 9800 run say [SFBA_TEST] assassin_second_hit_bypasses_iframes PASS
execute unless score #hp sfba_test matches 9800 run say [SFBA_TEST] assassin_second_hit_bypasses_iframes FAIL
execute store result score #hp sfba_test run data get entity SF3_R2 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] assassin_ally_unchanged PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] assassin_ally_unchanged FAIL
