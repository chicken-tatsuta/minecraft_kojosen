execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 unless score #state sf1_rt matches 3 run return fail
$execute unless data storage stateful:points points.$(id){registered:1,enabled:1} run return fail
$scoreboard players set #force sf3_rt $(owner)
execute unless score #force sf3_rt matches 0..2 run return fail
$scoreboard players operation point.$(id) sf3_owner = #force sf3_rt
$scoreboard players set point.$(id) sf3_prog 0
$scoreboard players operation point.$(id) sf3_state = #force sf3_rt
scoreboard players set #scan_only sf3_rt 1
function stateful:point/sample
scoreboard players set #scan_only sf3_rt 0
