$tag @a remove sf3_in_$(id)
$scoreboard players set point.$(id) sf3_red 0
$scoreboard players set point.$(id) sf3_blue 0
$execute in $(dim) positioned 0.0 0.0 0.0 positioned ~$(x) ~$(y) ~$(z) as @a[distance=..40,tag=sf1_active,tag=sf1_enrolled,team=stateful_red,gamemode=adventure,scores={sf1_wait=0,sf1_side=1},nbt=!{Health:0.0f}] if score @s sf1_epoch = #epoch sf1_rt if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{distance:{horizontal:{max:$(radius)},y:{max:$(height)}}}} run tag @s add sf3_in_$(id)
$execute in $(dim) positioned 0.0 0.0 0.0 positioned ~$(x) ~$(y) ~$(z) as @a[distance=..40,tag=sf1_active,tag=sf1_enrolled,team=stateful_blue,gamemode=adventure,scores={sf1_wait=0,sf1_side=2},nbt=!{Health:0.0f}] if score @s sf1_epoch = #epoch sf1_rt if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{distance:{horizontal:{max:$(radius)},y:{max:$(height)}}}} run tag @s add sf3_in_$(id)
$execute as @a[tag=sf3_in_$(id),team=stateful_red] run scoreboard players add point.$(id) sf3_red 1
$execute as @a[tag=sf3_in_$(id),team=stateful_blue] run scoreboard players add point.$(id) sf3_blue 1
