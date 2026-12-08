execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:point/apply_config
function stateful:point/reset_all
scoreboard players set #visual sf3_rt 0
tp @a[tag=sf3_bot] 0.000 -60.000 24.000
tp SF3_R1 6.000 -57.000 0.000
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 1 run say [SF3_TEST] cylinder_boundary_inclusive PASS
execute unless score point.a sf3_red matches 1 run say [SF3_TEST] cylinder_boundary_inclusive FAIL
tp SF3_R1 6.010 -60.000 0.000
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 0 run say [SF3_TEST] outside_horizontal PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] outside_horizontal FAIL
tp SF3_R1 0.000 -56.990 0.000
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 0 run say [SF3_TEST] outside_vertical PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] outside_vertical FAIL
tp SF3_R1 4.300 -60.000 4.300
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 0 run say [SF3_TEST] circle_not_square PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] circle_not_square FAIL
tp SF3_R1 5.000 -57.000 0.000
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 1 run say [SF3_TEST] cylinder_not_sphere PASS
execute unless score point.a sf3_red matches 1 run say [SF3_TEST] cylinder_not_sphere FAIL
tp SF3_R1 0.000 -60.000 0.000
gamemode spectator SF3_R1
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 0 run say [SF3_TEST] spectator_excluded PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] spectator_excluded FAIL
gamemode adventure SF3_R1
scoreboard players set SF3_R1 sf1_wait 1
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 0 run say [SF3_TEST] respawn_wait_excluded PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] respawn_wait_excluded FAIL
scoreboard players set SF3_R1 sf1_wait 0
tag SF3_R1 remove sf1_active
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 0 run say [SF3_TEST] non_active_excluded PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] non_active_excluded FAIL
tag SF3_R1 add sf1_active
tag SF3_R1 remove sf1_enrolled
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 0 run say [SF3_TEST] non_participant_excluded PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] non_participant_excluded FAIL
tag SF3_R1 add sf1_enrolled
team leave SF3_R1
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 0 run say [SF3_TEST] no_team_excluded PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] no_team_excluded FAIL
team join stateful_red SF3_R1
scoreboard players remove SF3_R1 sf1_epoch 1
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 0 run say [SF3_TEST] stale_epoch_excluded PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] stale_epoch_excluded FAIL
scoreboard players operation SF3_R1 sf1_epoch = #epoch sf1_rt
effect give SF3_R1 minecraft:invisibility 60 0 true
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 1 run say [SF3_TEST] invisible_participant_counts PASS
execute unless score point.a sf3_red matches 1 run say [SF3_TEST] invisible_participant_counts FAIL
effect clear SF3_R1 minecraft:invisibility
execute in minecraft:the_nether run tp SF3_R1 0.000 -60.000 0.000
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 0 run say [SF3_TEST] different_dimension_excluded PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] different_dimension_excluded FAIL
execute in minecraft:overworld run tp SF3_R1 0.000 -60.000 24.000
summon minecraft:armor_stand 0 -60 0 {Tags:["sf3_fixture"]}
summon minecraft:wolf 0 -60 0 {Tags:["sf3_fixture"],NoAI:1b}
function stateful:point/scan with storage stateful:points points.a
execute if score point.a sf3_red matches 0 run say [SF3_TEST] summons_and_pet_excluded PASS
execute unless score point.a sf3_red matches 0 run say [SF3_TEST] summons_and_pet_excluded FAIL
kill @e[tag=sf3_fixture]
say [SF3_SUITE] eligibility complete
