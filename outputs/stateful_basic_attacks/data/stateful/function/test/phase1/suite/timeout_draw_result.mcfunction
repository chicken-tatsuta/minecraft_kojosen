execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #winner sf1_rt matches 0 run say [SF1_TEST] timeout_equal_draw PASS
function stateful:point/mode_tdm
execute unless score #winner sf1_rt matches 0 run say [SF1_TEST] timeout_equal_draw FAIL
function stateful:game/reset
execute as @a[name=SF1_R2] run function stateful:team/leave
execute as @a[name=SF1_R3] run function stateful:team/leave
execute as @a[name=SF1_B2] run function stateful:team/leave
execute as @a[name=SF1_B3] run function stateful:team/leave
function stateful:test/phase1/normal_mode
function stateful:game/start
execute if score #state sf1_rt matches 0 run say [SF1_TEST] normal_requires_3v3 PASS
execute unless score #state sf1_rt matches 0 run say [SF1_TEST] normal_requires_3v3 FAIL
function stateful:test/phase1/test_mode
data modify storage stateful:tmp saved_spectator set from storage stateful:field spectator
data remove storage stateful:field spectator
function stateful:game/start
execute if score #state sf1_rt matches 0 run say [SF1_TEST] missing_point_blocks_start PASS
execute unless score #state sf1_rt matches 0 run say [SF1_TEST] missing_point_blocks_start FAIL
data modify storage stateful:field spectator set from storage stateful:tmp saved_spectator
scoreboard players add SF1_Red sf1_dead 1
schedule function stateful:test/phase1/suite/idle_result 1s replace
