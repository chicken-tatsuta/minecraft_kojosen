execute unless score #state sf1_rt matches 0 run return fail
$execute unless data storage stateful:points points.$(id) run return fail
$execute store result score #r sf3_rt run data get storage stateful:points points.$(id).radius 100
$scoreboard players set #r sf3_rt $(radius100)
$scoreboard players set #h sf3_rt $(height100)
execute unless score #r sf3_rt matches 50..3200 run return fail
execute unless score #h sf3_rt matches 25..1600 run return fail
$execute store result storage stateful:points points.$(id).radius double 0.01 run scoreboard players get #r sf3_rt
$execute store result storage stateful:points points.$(id).height double 0.01 run scoreboard players get #h sf3_rt
