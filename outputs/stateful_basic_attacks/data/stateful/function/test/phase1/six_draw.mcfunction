execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #winner sf1_rt matches 0 run say [SF1_TEST] real_simultaneous_death_draw PASS
execute unless score #winner sf1_rt matches 0 run say [SF1_TEST] real_simultaneous_death_draw FAIL
summon minecraft:armor_stand 0 -60 4 {Tags:["sf1_probe_owned"],NoGravity:1b,Invulnerable:1b}
summon minecraft:armor_stand 0 -60 5 {Tags:["sf1_probe_unrelated"],NoGravity:1b,Invulnerable:1b}
execute as @e[tag=sf1_probe_owned] run function stateful:combat/register_entity
summon minecraft:item 0 -60 6 {Tags:["sf1_probe_drop"],Item:{id:"minecraft:iron_sword",count:1,components:{"minecraft:custom_data":{stateful_match:1b}}}}
summon minecraft:item 0 -60 7 {Tags:["sf1_probe_private"],Item:{id:"minecraft:diamond",count:1}}
function stateful:game/reset
execute unless entity @e[tag=sf1_probe_owned] run say [SF1_TEST] reset_registered_entity_removed PASS
execute if entity @e[tag=sf1_probe_owned] run say [SF1_TEST] reset_registered_entity_removed FAIL
execute if entity @e[tag=sf1_probe_unrelated] run say [SF1_TEST] reset_unrelated_entity_preserved PASS
execute unless entity @e[tag=sf1_probe_unrelated] run say [SF1_TEST] reset_unrelated_entity_preserved FAIL
execute unless entity @e[tag=sf1_probe_drop] run say [SF1_TEST] reset_match_drop_removed PASS
execute if entity @e[tag=sf1_probe_drop] run say [SF1_TEST] reset_match_drop_removed FAIL
execute if entity @e[tag=sf1_probe_private] run say [SF1_TEST] reset_private_drop_preserved PASS
execute unless entity @e[tag=sf1_probe_private] run say [SF1_TEST] reset_private_drop_preserved FAIL
player SF1_Red spawn at -8 -60 0 facing 0 0 in minecraft:overworld in survival
player SF1_Blue spawn at 8 -60 0 facing 180 0 in minecraft:overworld in survival
schedule function stateful:test/phase1/stale_result 2s replace
