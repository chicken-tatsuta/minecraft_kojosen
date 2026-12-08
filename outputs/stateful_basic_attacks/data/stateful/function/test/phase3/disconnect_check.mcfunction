execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score point.a sf3_prog matches 700 run say [SF3_TEST] disconnect_holds_progress PASS
execute unless score point.a sf3_prog matches 700 run say [SF3_TEST] disconnect_holds_progress FAIL
execute if score point.a sf3_red matches 0 run say [SF3_TEST] disconnected_player_excluded PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] disconnected_player_excluded FAIL
execute if score stateful:RED sf1_tickets matches 29 run say [SF3_TEST] disconnect_no_death_penalty PASS
execute unless score stateful:RED sf1_tickets matches 29 run say [SF3_TEST] disconnect_no_death_penalty FAIL
