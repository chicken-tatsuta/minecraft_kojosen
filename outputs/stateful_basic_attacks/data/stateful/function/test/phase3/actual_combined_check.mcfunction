execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score stateful:RED sf1_tickets matches 0 run say [SF3_TEST] real_death_and_bleed_red_zero PASS
execute unless score stateful:RED sf1_tickets matches 0 run say [SF3_TEST] real_death_and_bleed_red_zero FAIL
execute if score stateful:BLUE sf1_tickets matches 0 run say [SF3_TEST] real_death_blue_zero PASS
execute unless score stateful:BLUE sf1_tickets matches 0 run say [SF3_TEST] real_death_blue_zero FAIL
execute if score #winner sf1_rt matches 0 run say [SF3_TEST] simultaneous_zero_draw PASS
execute unless score #winner sf1_rt matches 0 run say [SF3_TEST] simultaneous_zero_draw FAIL
execute if score #state sf1_rt matches 4 run say [SF3_TEST] match_finished PASS
execute unless score #state sf1_rt matches 4 run say [SF3_TEST] match_finished FAIL
scoreboard players operation #saved sf3_test = #red_debt sf3_rt
