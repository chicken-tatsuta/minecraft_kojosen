execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 3 run return fail
function stateful:point/mode_tdm
scoreboard players set #suite sf1_rt 1
execute if score stateful:RED sf1_tickets matches 30 run say [SF1_TEST] initial_30 PASS
execute unless score stateful:RED sf1_tickets matches 30 run say [SF1_TEST] initial_30 FAIL
scoreboard players operation #epoch_before sf1_rt = #epoch sf1_rt
function stateful:game/start
execute if score #epoch_before sf1_rt = #epoch sf1_rt run say [SF1_TEST] double_start_blocked PASS
execute unless score #epoch_before sf1_rt = #epoch sf1_rt run say [SF1_TEST] double_start_blocked FAIL
damage @a[name=SF1_Red,limit=1] 1000 minecraft:out_of_world
schedule function stateful:test/phase1/suite/death_result 5t replace
