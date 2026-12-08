execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #winner sf1_rt matches 0 run say [SF1_TEST] simultaneous_zero_draw PASS
function stateful:point/mode_tdm
execute unless score #winner sf1_rt matches 0 run say [SF1_TEST] simultaneous_zero_draw FAIL
execute if score #state sf1_rt matches 4 run say [SF1_TEST] finished_state PASS
execute unless score #state sf1_rt matches 4 run say [SF1_TEST] finished_state FAIL
execute if score stateful:RED sf1_tickets matches 0 run say [SF1_TEST] red_clamp_zero PASS
execute unless score stateful:RED sf1_tickets matches 0 run say [SF1_TEST] red_clamp_zero FAIL
execute if score stateful:BLUE sf1_tickets matches 0 run say [SF1_TEST] blue_clamp_zero PASS
execute unless score stateful:BLUE sf1_tickets matches 0 run say [SF1_TEST] blue_clamp_zero FAIL
function stateful:game/finish_red
execute if score #winner sf1_rt matches 0 run say [SF1_TEST] double_finish_blocked PASS
execute unless score #winner sf1_rt matches 0 run say [SF1_TEST] double_finish_blocked FAIL
function stateful:game/reset
data modify storage stateful:config values.tickets set value 30
data modify storage stateful:config values.time_seconds set value 2
function stateful:game/start
schedule function stateful:test/phase1/suite/timeout_damage 25t replace
