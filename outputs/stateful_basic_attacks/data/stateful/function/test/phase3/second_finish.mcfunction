execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #winner sf1_rt matches 2 run say [SF3_TEST] bleed_decides_blue_victory PASS
execute unless score #winner sf1_rt matches 2 run say [SF3_TEST] bleed_decides_blue_victory FAIL
execute if score #state sf1_rt matches 4 run say [SF3_TEST] second_match_finished PASS
execute unless score #state sf1_rt matches 4 run say [SF3_TEST] second_match_finished FAIL
function stateful:game/reset
execute if score #state sf1_rt matches 0 run say [SF3_TEST] second_reset_idle PASS
execute unless score #state sf1_rt matches 0 run say [SF3_TEST] second_reset_idle FAIL
