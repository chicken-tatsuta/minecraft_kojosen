execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:test/basic/heal
tp SF3_B1 2.0 -60.0 0.0
tp SF3_B2 0.0 -60.0 -2.0
sf_basic_test SF3_R1 tank SF3_B1
execute store result score #hp sfba_test run data get entity SF3_B1 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] tank_side_outside_120 PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] tank_side_outside_120 FAIL
execute store result score #hp sfba_test run data get entity SF3_B2 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] tank_rear_excluded PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] tank_rear_excluded FAIL
tp SF3_B1 0.0 -60.0 4.5
tp SF3_B2 0.0 -60.0 6.0
spell_cooldown clear SF3_R1
sf_basic_test SF3_R1 clear SF3_B1
sf_basic_test SF3_R1 tank SF3_B1
execute store result score #hp sfba_test run data get entity SF3_B1 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] tank_range_outside_4 PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] tank_range_outside_4 FAIL
tp SF3_B1 0.0 -60.0 2.0
tp SF3_B2 1.0 -60.0 2.0
