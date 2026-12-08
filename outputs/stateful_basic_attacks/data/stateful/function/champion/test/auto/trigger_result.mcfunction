execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score S2_Test sf2_role matches 1 run say [SF2_TEST] trigger_selects_assassin PASS
execute unless score S2_Test sf2_role matches 1 run say [SF2_TEST] trigger_selects_assassin FAIL
function stateful:game/start
schedule function stateful:champion/test/auto/running 6s replace
