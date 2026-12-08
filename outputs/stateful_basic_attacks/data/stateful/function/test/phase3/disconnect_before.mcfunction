execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:point/reset_all
tp @a[tag=sf3_bot] 0.0 -60.0 24.0
tp SF3_R2 0.0 -60.0 0.0
scoreboard players set #step sf3_rt 0
