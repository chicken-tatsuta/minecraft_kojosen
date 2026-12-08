execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score stateful:RED sf1_tickets matches 29 run say [SF3_TEST] real_2points_600_bleed PASS
execute unless score stateful:RED sf1_tickets matches 29 run say [SF3_TEST] real_2points_600_bleed FAIL
