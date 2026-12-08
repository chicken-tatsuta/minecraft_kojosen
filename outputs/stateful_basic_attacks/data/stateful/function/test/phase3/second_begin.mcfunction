execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #state sf1_rt matches 3 run say [SF3_TEST] second_match_started PASS
execute unless score #state sf1_rt matches 3 run say [SF3_TEST] second_match_started FAIL
execute if score point.a sf3_owner matches 0 run say [SF3_TEST] new_match_neutral PASS
execute unless score point.a sf3_owner matches 0 run say [SF3_TEST] new_match_neutral FAIL
execute if score #red_debt sf3_rt matches 0 run say [SF3_TEST] new_match_debt_reset PASS
execute unless score #red_debt sf3_rt matches 0 run say [SF3_TEST] new_match_debt_reset FAIL
tp @a[tag=sf3_bot] 0.0 -60.0 24.0
function stateful:point/force/a/blue
function stateful:point/force/b/blue
scoreboard players set stateful:RED sf1_tickets 1
scoreboard players set #red_debt sf3_rt 178500
scoreboard players set #step sf3_rt 4
