execute unless data storage stateful:lab {allowed:1b} run return fail
spell_cooldown clear SF3_R2
sf_basic_test SF3_R2 clear SF3_B1
scoreboard players set SF3_R2 sf1_wait 1
sf_basic_test SF3_R2 mage SF3_B1
execute store result score #casts sfba_test run sf_basic_test SF3_R2 casts SF3_B1
execute if score #casts sfba_test matches 0 run say [SFBA_TEST] running_respawn_wait_cannot_cast PASS
execute unless score #casts sfba_test matches 0 run say [SFBA_TEST] running_respawn_wait_cannot_cast FAIL
scoreboard players set SF3_R2 sf1_wait 0
sf_basic_test SF3_R2 mage SF3_B1
execute store result score #casts sfba_test run sf_basic_test SF3_R2 casts SF3_B1
execute if score #casts sfba_test matches 1 run say [SFBA_TEST] living_positive_control_can_cast PASS
execute unless score #casts sfba_test matches 1 run say [SFBA_TEST] living_positive_control_can_cast FAIL
function stateful:game/stop
function stateful:game/reset
