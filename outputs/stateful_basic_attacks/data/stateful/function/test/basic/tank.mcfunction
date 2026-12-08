execute unless data storage stateful:lab {allowed:1b} run return fail
sf_basic_test SF3_R1 tank SF3_B1
execute store result score #hp sfba_test run data get entity SF3_B1 Health 100
execute if score #hp sfba_test matches 9700 run say [SFBA_TEST] tank_primary_3 PASS
execute unless score #hp sfba_test matches 9700 run say [SFBA_TEST] tank_primary_3 FAIL
execute store result score #hp sfba_test run data get entity SF3_B2 Health 100
execute if score #hp sfba_test matches 9700 run say [SFBA_TEST] tank_multiple_targets PASS
execute unless score #hp sfba_test matches 9700 run say [SFBA_TEST] tank_multiple_targets FAIL
execute store result score #hp sfba_test run data get entity SF3_R2 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] tank_ally_immune PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] tank_ally_immune FAIL
