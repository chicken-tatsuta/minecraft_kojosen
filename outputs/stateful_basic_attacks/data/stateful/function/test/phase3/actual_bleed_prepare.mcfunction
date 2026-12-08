execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:point/reset_all
tp @a[tag=sf3_bot] 0.0 -60.0 24.0
function stateful:point/force/a/blue
function stateful:point/force/b/blue
scoreboard players set #step sf3_rt 0
scoreboard players set stateful:RED sf1_tickets 30
scoreboard players set stateful:BLUE sf1_tickets 30
