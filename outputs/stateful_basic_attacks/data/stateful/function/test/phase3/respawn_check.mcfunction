execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score SF3_R1 sf1_wait matches 0 run say [SF3_TEST] respawn_wait_ends PASS
execute unless score SF3_R1 sf1_wait matches 0 run say [SF3_TEST] respawn_wait_ends FAIL
execute if score SF3_R1 sf2_role matches 1 run say [SF3_TEST] champion_preserved_on_respawn PASS
execute unless score SF3_R1 sf2_role matches 1 run say [SF3_TEST] champion_preserved_on_respawn FAIL
execute if entity @a[name=SF3_R1,gamemode=adventure] run say [SF3_TEST] respawn_adventure PASS
execute unless entity @a[name=SF3_R1,gamemode=adventure] run say [SF3_TEST] respawn_adventure FAIL
execute if score stateful:RED sf1_tickets matches 29 run say [SF3_TEST] death_not_double_counted PASS
execute unless score stateful:RED sf1_tickets matches 29 run say [SF3_TEST] death_not_double_counted FAIL
