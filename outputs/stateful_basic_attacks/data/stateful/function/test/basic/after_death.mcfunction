execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score stateful:RED sf1_tickets matches 29 run say [SFBA_TEST] death_ticket_preserved PASS
execute unless score stateful:RED sf1_tickets matches 29 run say [SFBA_TEST] death_ticket_preserved FAIL
execute if score SF3_R1 sf1_wait matches 1 run say [SFBA_TEST] respawn_wait_preserved PASS
execute unless score SF3_R1 sf1_wait matches 1 run say [SFBA_TEST] respawn_wait_preserved FAIL
