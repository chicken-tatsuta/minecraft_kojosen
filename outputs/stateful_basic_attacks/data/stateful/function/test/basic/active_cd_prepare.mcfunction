execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:test/basic/heal
sf_basic_test SF3_R1 oldset SF3_B1
sf_basic_test SF3_R1 assassin SF3_B1
execute store result score #remaining sfba_test run sf_basic_test SF3_R1 oldcd SF3_B1
execute if score #remaining sfba_test matches 1.. run say [SFBA_TEST] basic_does_not_reset_other_skill_cd PASS
execute unless score #remaining sfba_test matches 1.. run say [SFBA_TEST] basic_does_not_reset_other_skill_cd FAIL
