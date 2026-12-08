execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score SF3_R1 sf1_wait matches 1 run say [SF3_TEST] death_enters_wait PASS
execute unless score SF3_R1 sf1_wait matches 1 run say [SF3_TEST] death_enters_wait FAIL
execute if score stateful:RED sf1_tickets matches 29 run say [SF3_TEST] real_death_ticket_once PASS
execute unless score stateful:RED sf1_tickets matches 29 run say [SF3_TEST] real_death_ticket_once FAIL
execute if score point.a sf3_red matches 0 run say [SF3_TEST] dead_player_excluded PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] dead_player_excluded FAIL
execute if score point.a sf3_prog matches 3500 run say [SF3_TEST] death_holds_partial_capture PASS
execute unless score point.a sf3_prog matches 3500 run say [SF3_TEST] death_holds_partial_capture FAIL
