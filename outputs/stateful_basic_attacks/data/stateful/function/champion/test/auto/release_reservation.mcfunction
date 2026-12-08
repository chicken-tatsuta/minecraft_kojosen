execute unless data storage stateful:lab {allowed:1b} run return fail
execute as @a[name=S2_R1] run function stateful:team/leave
execute as @a[name=S2_R2] run function stateful:champion/select/mage
execute if score S2_R2 sf2_role matches 2 run say [SF2_TEST] leave_releases_reservation PASS
execute unless score S2_R2 sf2_role matches 2 run say [SF2_TEST] leave_releases_reservation FAIL
execute as @a[name=S2_R1] run function stateful:team/join_red
execute as @a[name=S2_R1] run function stateful:champion/select/tank
execute as @a[name=S2_Test] run function stateful:team/join_red
scoreboard players enable S2_Test sf2_pick
execute as @a[name=S2_Test] run trigger sf2_pick set 1
schedule function stateful:champion/test/auto/trigger_result 2t replace
