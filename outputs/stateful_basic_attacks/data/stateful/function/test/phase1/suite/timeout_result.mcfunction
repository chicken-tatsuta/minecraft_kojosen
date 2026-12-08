execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #winner sf1_rt matches 1 run say [SF1_TEST] timeout_higher_red PASS
function stateful:point/mode_tdm
execute unless score #winner sf1_rt matches 1 run say [SF1_TEST] timeout_higher_red FAIL
function stateful:game/reset
function stateful:game/start
schedule function stateful:test/phase1/suite/timeout_draw_result 4s replace
