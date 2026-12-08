execute unless data storage stateful:lab {allowed:1b} run return fail
execute as @e[tag=sf1_probe_ownerarrow] run function stateful:combat/consider
execute if entity @e[tag=sf1_probe_ownerarrow,tag=sf1_entity] run say [SF1_TEST] offline_projectile_owner_tracked PASS
execute unless entity @e[tag=sf1_probe_ownerarrow,tag=sf1_entity] run say [SF1_TEST] offline_projectile_owner_tracked FAIL
function stateful:game/reset
execute unless entity @e[tag=sf1_probe_ownerarrow] run say [SF1_TEST] offline_owned_entity_cleaned PASS
execute if entity @e[tag=sf1_probe_ownerarrow] run say [SF1_TEST] offline_owned_entity_cleaned FAIL
player SF1_Red spawn at -8 -60 0 facing 0 0 in minecraft:overworld in survival
