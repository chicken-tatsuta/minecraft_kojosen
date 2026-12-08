execute unless data storage stateful:lab {allowed:1b} run return fail
execute if entity @a[name=SF1_Red,gamemode=adventure] run say [SF1_TEST] respawn_adventure PASS
function stateful:point/mode_tdm
execute unless entity @a[name=SF1_Red,gamemode=adventure] run say [SF1_TEST] respawn_adventure FAIL
execute if entity @a[name=SF1_Red,x=-8,y=-60,z=0,distance=..1] run say [SF1_TEST] respawn_team_location PASS
execute unless entity @a[name=SF1_Red,x=-8,y=-60,z=0,distance=..1] run say [SF1_TEST] respawn_team_location FAIL
execute if score SF1_Red sf1_wait matches 0 run say [SF1_TEST] respawn_wait_cleared PASS
execute unless score SF1_Red sf1_wait matches 0 run say [SF1_TEST] respawn_wait_cleared FAIL
function stateful:game/reset
execute if score #state sf1_rt matches 0 run say [SF1_TEST] reset_idle PASS
execute unless score #state sf1_rt matches 0 run say [SF1_TEST] reset_idle FAIL
data modify storage stateful:config values.tickets set value 1
data modify storage stateful:config values.countdown_seconds set value 1
function stateful:game/start
schedule function stateful:test/phase1/suite/double_zero 2s replace
