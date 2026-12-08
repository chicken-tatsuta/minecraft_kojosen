execute unless data storage stateful:lab {allowed:1b} run return fail
execute store result score #hp sfba_test run data get entity SF3_R2 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] support_projectile_through_ally_immune PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] support_projectile_through_ally_immune FAIL
tp SF3_R2 -1.0 -60.0 2.0
tp SF3_B1 0.0 -60.0 2.0
tp SF3_B2 1.0 -60.0 2.0
