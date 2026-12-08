$execute unless data storage stateful:points points.$(id){enabled:1,registered:1} run return 0
$function stateful:point/scan with storage stateful:points points.$(id)
$execute unless score #scan_only sf3_rt matches 1 run function stateful:point/advance {id:"$(id)"}
$function stateful:point/sync with storage stateful:points points.$(id)
$execute if score point.$(id) sf3_owner matches 1 run scoreboard players add #red_owned sf3_rt 1
$execute if score point.$(id) sf3_owner matches 2 run scoreboard players add #blue_owned sf3_rt 1
