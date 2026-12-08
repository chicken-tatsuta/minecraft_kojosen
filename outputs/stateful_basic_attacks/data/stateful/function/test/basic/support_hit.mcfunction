execute unless data storage stateful:lab {allowed:1b} run return fail
execute store result score #hp sfba_test run data get entity SF3_B1 Health 100
execute if score #hp sfba_test matches 9850 run say [SFBA_TEST] support_projectile_damage PASS
execute unless score #hp sfba_test matches 9850 run say [SFBA_TEST] support_projectile_damage FAIL
execute store result score #hp sfba_test run data get entity SF3_R2 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] support_ally_unchanged PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] support_ally_unchanged FAIL
