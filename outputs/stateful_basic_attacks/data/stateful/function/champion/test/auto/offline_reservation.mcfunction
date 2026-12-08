execute unless data storage stateful:lab {allowed:1b} run return fail
execute as @a[name=S2_R2] run function stateful:champion/select/mage
execute if score S2_R2 sf2_role matches 3 run say [SF2_TEST] offline_reservation_kept PASS
execute unless score S2_R2 sf2_role matches 3 run say [SF2_TEST] offline_reservation_kept FAIL
player S2_R1 spawn at -8 -60 0 facing 0 0 in minecraft:overworld in survival
schedule function stateful:champion/test/auto/release_reservation 2s replace
