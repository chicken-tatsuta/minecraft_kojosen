execute unless data storage stateful:lab {allowed:1b} run return fail
sf_basic_test SF3_R1 oldmelee SF3_B1
execute store result score #hp sfba_test run data get entity SF3_B1 Health 100
execute if score #hp sfba_test matches 9550 run say [SFBA_TEST] legacy_melee_skill_damage_preserved PASS
execute unless score #hp sfba_test matches 9550 run say [SFBA_TEST] legacy_melee_skill_damage_preserved FAIL
execute as SF3_R1 run function stateful:champion/test/resupply
player SF3_R1 hotbar 1
