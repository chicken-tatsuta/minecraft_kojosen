execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:test/basic/heal
sf_basic_test SF3_R1 support SF3_B1
item replace entity SF3_R1 inventory.0 from entity SF3_R1 hotbar.0
execute as SF3_R1 run function stateful:champion/test/resupply
sf_basic_test SF3_R1 support SF3_B1
execute store result score #casts sfba_test run sf_basic_test SF3_R1 casts SF3_B1
execute if score #casts sfba_test matches 1 run say [SFBA_TEST] support_duplicate_resupply_cannot_bypass_cd PASS
execute unless score #casts sfba_test matches 1 run say [SFBA_TEST] support_duplicate_resupply_cannot_bypass_cd FAIL
