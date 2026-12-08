execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:point/force/a/red
function stateful:point/force/b/red
scoreboard players set #blue_debt sf3_rt 90000
function stateful:game/stop
scoreboard players operation #saved sf3_test = #blue_debt sf3_rt
