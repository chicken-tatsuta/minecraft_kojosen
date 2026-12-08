execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:test/basic/heal
sf_basic_test SF3_R1 assassin SF3_R2
execute store result score #hp sfba_test run data get entity SF3_R2 Health 100
execute if score #hp sfba_test matches 10000 run say [SFBA_TEST] assassin_direct_ally_immune PASS
execute unless score #hp sfba_test matches 10000 run say [SFBA_TEST] assassin_direct_ally_immune FAIL
