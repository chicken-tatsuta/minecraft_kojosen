execute unless data storage stateful:lab {allowed:1b} run return fail
execute if entity @a[name=SF1_Red,gamemode=spectator,scores={sf1_wait=1}] run say [SF1_TEST] respawn_not_before_8s PASS
execute unless entity @a[name=SF1_Red,gamemode=spectator,scores={sf1_wait=1}] run say [SF1_TEST] respawn_not_before_8s FAIL
