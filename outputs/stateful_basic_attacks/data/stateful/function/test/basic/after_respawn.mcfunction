execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score SF3_R1 sf1_wait matches 0 run say [SFBA_TEST] respawn_completed PASS
execute unless score SF3_R1 sf1_wait matches 0 run say [SFBA_TEST] respawn_completed FAIL
execute if items entity SF3_R1 hotbar.0 minecraft:stick[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:assassin/basic_attack"]}] run say [SFBA_TEST] basic_restored_after_death PASS
execute unless items entity SF3_R1 hotbar.0 minecraft:stick[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:assassin/basic_attack"]}] run say [SFBA_TEST] basic_restored_after_death FAIL
tp SF3_R2 0.0 -60.0 0.0 0 0
tp SF3_B1 0.0 -60.0 20.0
player SF3_R2 hotbar 1
