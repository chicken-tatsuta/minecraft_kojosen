execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score point.a sf3_owner matches 1 run say [SFBA_TEST] capture_system_preserved PASS
execute unless score point.a sf3_owner matches 1 run say [SFBA_TEST] capture_system_preserved FAIL
damage SF3_R1 1000 minecraft:out_of_world
