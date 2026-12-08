execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score #state sf1_rt matches 3 run say [SF1_TEST] normal_3v3_start PASS
execute unless score #state sf1_rt matches 3 run say [SF1_TEST] normal_3v3_start FAIL
scoreboard players set stateful:RED sf1_tickets 1
scoreboard players set stateful:BLUE sf1_tickets 1
damage @a[name=SF1_Red,limit=1] 1000 minecraft:out_of_world
damage @a[name=SF1_Blue,limit=1] 1000 minecraft:out_of_world
schedule function stateful:test/phase1/six_draw 5t replace
