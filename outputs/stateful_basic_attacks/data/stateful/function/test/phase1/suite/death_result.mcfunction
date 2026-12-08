execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score stateful:RED sf1_tickets matches 29 run say [SF1_TEST] real_death_ticket_29 PASS
execute unless score stateful:RED sf1_tickets matches 29 run say [SF1_TEST] real_death_ticket_29 FAIL
execute if score SF1_Red sf1_wait matches 1 run say [SF1_TEST] offline_death_wait PASS
execute unless score SF1_Red sf1_wait matches 1 run say [SF1_TEST] offline_death_wait FAIL
scoreboard players operation #due_before sf1_rt = SF1_Red sf1_due
schedule function stateful:test/phase1/suite/rejoin 1s replace
