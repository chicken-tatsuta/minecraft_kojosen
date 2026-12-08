execute unless data storage stateful:lab {allowed:1b} run return fail
scoreboard players set #test_boot sf1_rt 1
tag @s add sf1_test_booted
tag @s add sf1_test_runner
function stateful:game/setup
function stateful:test/phase1/test_mode
difficulty peaceful
gamerule minecraft:spawn_mobs false
gamerule minecraft:fire_spread_radius_around_player 0
tp @s -8 -60 0 0 0
function stateful:field/set_red_spawn
tp @s 8 -60 0 180 0
function stateful:field/set_blue_spawn
tp @s 0 -60 -10 0 0
function stateful:field/set_lobby
tp @s 0 -55 0 0 0
function stateful:field/set_spectator
player SF1_Red spawn at -8 -60 0 facing 0 0 in minecraft:overworld in survival
player SF1_Blue spawn at 8 -60 0 facing 180 0 in minecraft:overworld in survival
schedule function stateful:test/phase1/enroll_bots 3s replace
