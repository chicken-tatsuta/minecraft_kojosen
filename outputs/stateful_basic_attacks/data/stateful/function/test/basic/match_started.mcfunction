execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #state sf1_rt matches 3 run say [SFBA_TEST] conquest_starts_with_guard PASS
execute unless score #state sf1_rt matches 3 run say [SFBA_TEST] conquest_starts_with_guard FAIL
execute if items entity SF3_R1 hotbar.0 minecraft:stick[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:assassin/basic_attack"]}] run say [SFBA_TEST] new_loadout_in_match PASS
execute unless items entity SF3_R1 hotbar.0 minecraft:stick[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:assassin/basic_attack"]}] run say [SFBA_TEST] new_loadout_in_match FAIL
function stateful:test/phase3/live_prepare
