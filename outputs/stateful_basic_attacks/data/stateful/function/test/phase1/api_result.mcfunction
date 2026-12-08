execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score stateful:RED sf1_tickets matches 35 run say [SF1_TEST] positive_ticket_api PASS
function stateful:point/mode_tdm
execute unless score stateful:RED sf1_tickets matches 35 run say [SF1_TEST] positive_ticket_api FAIL
execute if score stateful:BLUE sf1_tickets matches 0 run say [SF1_TEST] negative_ticket_clamped PASS
execute unless score stateful:BLUE sf1_tickets matches 0 run say [SF1_TEST] negative_ticket_clamped FAIL
execute if score #winner sf1_rt matches 1 run say [SF1_TEST] ticket_api_victory PASS
execute unless score #winner sf1_rt matches 1 run say [SF1_TEST] ticket_api_victory FAIL
function stateful:game/reset
function stateful:game/start
function stateful:game/stop
execute if score #state sf1_rt matches 4 run say [SF1_TEST] countdown_stop_finished PASS
execute unless score #state sf1_rt matches 4 run say [SF1_TEST] countdown_stop_finished FAIL
execute if score #winner sf1_rt matches -1 run say [SF1_TEST] stop_no_winner PASS
execute unless score #winner sf1_rt matches -1 run say [SF1_TEST] stop_no_winner FAIL
function stateful:game/reset
