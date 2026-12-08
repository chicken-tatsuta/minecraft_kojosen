execute unless score #state sf1_rt matches 2 run return fail
data modify storage stateful:tmp baseline_queue set from storage stateful:game roster
function stateful:game/baseline_queue
scoreboard players set #state sf1_rt 3
execute as @a[tag=sf1_active] run scoreboard players operation @s sf2_locked = @s sf2_role
scoreboard players reset @a sf2_pick
execute as @a[tag=sf1_active] at @s run function stateful:session/spawn
title @a title {"text":"START","color":"gold"}
execute if score #verbose sfba_rt matches 1 run say [STATEFUL_EVENT] RUNNING
function stateful:point/begin
