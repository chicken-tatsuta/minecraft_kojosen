execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score stateful:RED sf1_tickets matches 29 run say [SF2_TEST] phase1_ticket_decrements PASS
execute unless score stateful:RED sf1_tickets matches 29 run say [SF2_TEST] phase1_ticket_decrements FAIL
player S2_R1 spawn at -8 -60 0 facing 0 0 in minecraft:overworld in survival
schedule function stateful:champion/test/auto/respawn_result 9s replace
