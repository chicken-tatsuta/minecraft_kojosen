execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score S2_R1 sf2_role matches 3 run say [SF2_TEST] same_champion_after_death PASS
execute unless score S2_R1 sf2_role matches 3 run say [SF2_TEST] same_champion_after_death FAIL
execute store result score #actual sf2_rt run attribute S2_R1 minecraft:max_health get 1000
execute if score #actual sf2_rt matches 40000 run say [SF2_TEST] tank_hp_restored_after_respawn PASS
execute unless score #actual sf2_rt matches 40000 run say [SF2_TEST] tank_hp_restored_after_respawn FAIL
execute if entity @a[name=S2_R1,nbt={Health:40.0f}] run say [SF2_TEST] tank_health_full_after_respawn PASS
execute unless entity @a[name=S2_R1,nbt={Health:40.0f}] run say [SF2_TEST] tank_health_full_after_respawn FAIL
execute if items entity @a[name=S2_R1,limit=1] hotbar.1 minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:champion/tank/sweep"]}] run say [SF2_TEST] tank_skills_restored_after_respawn PASS
execute unless items entity @a[name=S2_R1,limit=1] hotbar.1 minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:champion/tank/sweep"]}] run say [SF2_TEST] tank_skills_restored_after_respawn FAIL
function stateful:game/stop
execute store result score #actual sf2_rt run attribute S2_R1 minecraft:max_health base get 1000
execute if score #actual sf2_rt matches 20000 run say [SF2_TEST] finish_restores_original_base PASS
execute unless score #actual sf2_rt matches 20000 run say [SF2_TEST] finish_restores_original_base FAIL
function stateful:game/reset
execute store result score #actual sf2_rt run clear S2_R1 *[minecraft:custom_data~{stateful_champion:1b}] 0
execute if score #actual sf2_rt matches 0 run say [SF2_TEST] reset_clears_loadout PASS
execute unless score #actual sf2_rt matches 0 run say [SF2_TEST] reset_clears_loadout FAIL
execute as @a[name=S2_R1] run function stateful:team/leave
execute as @a[name=S2_R2] run function stateful:team/leave
execute as @a[name=S2_B1] run function stateful:team/leave
execute as @a[name=S2_B2] run function stateful:team/leave
execute as @a[name=S2_Test] run function stateful:team/leave
say [SF2_TEST] SELECTION AND MATCH SUITE COMPLETE
