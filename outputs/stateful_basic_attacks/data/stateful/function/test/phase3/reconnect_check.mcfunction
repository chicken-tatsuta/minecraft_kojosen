execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score point.a sf3_red matches 1 run say [SF3_TEST] reconnected_player_counts PASS
execute unless score point.a sf3_red matches 1 run say [SF3_TEST] reconnected_player_counts FAIL
execute if score SF3_R2 sf2_role matches 2 run say [SF3_TEST] reconnect_champion_preserved PASS
execute unless score SF3_R2 sf2_role matches 2 run say [SF3_TEST] reconnect_champion_preserved FAIL
