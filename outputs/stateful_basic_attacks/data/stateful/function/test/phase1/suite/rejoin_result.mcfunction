execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score stateful:RED sf1_tickets matches 29 run say [SF1_TEST] rejoin_no_duplicate PASS
execute unless score stateful:RED sf1_tickets matches 29 run say [SF1_TEST] rejoin_no_duplicate FAIL
execute if score SF1_Red sf1_due = #due_before sf1_rt run say [SF1_TEST] rejoin_preserves_deadline PASS
execute unless score SF1_Red sf1_due = #due_before sf1_rt run say [SF1_TEST] rejoin_preserves_deadline FAIL
execute if entity @a[name=SF1_Red,gamemode=spectator] run say [SF1_TEST] rejoin_wait_spectator PASS
execute unless entity @a[name=SF1_Red,gamemode=spectator] run say [SF1_TEST] rejoin_wait_spectator FAIL
schedule function stateful:test/phase1/suite/respawn_result 8s replace
