$execute unless data storage stateful:points points.$(id){enabled:1} run return 0
$execute unless data storage stateful:points points.$(id){registered:1} run scoreboard players set #valid sf1_rt 0
$execute if data storage stateful:points points.$(id){registered:1} run scoreboard players add #registered sf3_rt 1
$execute store result score #r sf3_rt run data get storage stateful:points points.$(id).radius 100
$execute store result score #h sf3_rt run data get storage stateful:points points.$(id).height 100
execute unless score #r sf3_rt matches 50..3200 run scoreboard players set #valid sf1_rt 0
execute unless score #h sf3_rt matches 25..1600 run scoreboard players set #valid sf1_rt 0
