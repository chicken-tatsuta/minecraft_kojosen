execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #state sf1_rt matches 3 run say [SF2_TEST] phase2_match_running PASS
execute unless score #state sf1_rt matches 3 run say [SF2_TEST] phase2_match_running FAIL
execute as @a[name=S2_R1] run function stateful:champion/select/support
execute if score S2_R1 sf2_role matches 3 run say [SF2_TEST] normal_role_change_locked PASS
execute unless score S2_R1 sf2_role matches 3 run say [SF2_TEST] normal_role_change_locked FAIL
execute as @a[name=S2_R2] run function stateful:champion/admin/force/assassin
execute if score S2_R2 sf2_role matches 1 run say [SF2_TEST] admin_force_changes_role PASS
execute unless score S2_R2 sf2_role matches 1 run say [SF2_TEST] admin_force_changes_role FAIL
execute store result score #actual sf2_rt run attribute S2_R2 minecraft:max_health get 1000
execute if score #actual sf2_rt matches 16000 run say [SF2_TEST] admin_force_stats_no_accumulation PASS
execute unless score #actual sf2_rt matches 16000 run say [SF2_TEST] admin_force_stats_no_accumulation FAIL
damage @a[name=S2_R1,limit=1] 1000 minecraft:out_of_world
schedule function stateful:champion/test/auto/death_result 5t replace
