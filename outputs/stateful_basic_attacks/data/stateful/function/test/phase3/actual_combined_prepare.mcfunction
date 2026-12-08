execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:point/reset_all
tp @a[tag=sf3_bot] 0.0 -60.0 24.0
function stateful:point/force/a/blue
function stateful:point/force/b/blue
scoreboard players set #red_debt sf3_rt 178500
scoreboard players set #step sf3_rt 4
scoreboard players set stateful:RED sf1_tickets 2
scoreboard players set stateful:BLUE sf1_tickets 1
damage SF3_R1 1000 minecraft:out_of_world
damage SF3_B1 1000 minecraft:out_of_world
