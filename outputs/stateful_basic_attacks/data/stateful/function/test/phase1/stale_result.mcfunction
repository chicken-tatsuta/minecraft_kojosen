execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless entity @a[name=SF1_Red,tag=sf1_active] run say [SF1_TEST] old_match_rejoin_cleared PASS
execute if entity @a[name=SF1_Red,tag=sf1_active] run say [SF1_TEST] old_match_rejoin_cleared FAIL
execute if score SF1_Red sf1_wait matches 0 run say [SF1_TEST] old_match_wait_cleared PASS
execute unless score SF1_Red sf1_wait matches 0 run say [SF1_TEST] old_match_wait_cleared FAIL
say [SF1_TEST] SIX BOT TEST COMPLETE
