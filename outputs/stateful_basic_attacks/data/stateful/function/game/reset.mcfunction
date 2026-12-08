execute if score #state sf1_rt matches 5 run return fail
function stateful:combat/cleanup_loaded
scoreboard players set #state sf1_rt 5
function stateful:point/reset
scoreboard players add #epoch sf1_rt 1
execute as @a[tag=sf1_enrolled] run function stateful:session/stale
execute as @a[tag=sf1_watch] run function stateful:session/restore_mode
tag @a[tag=sf1_watch] remove sf1_watch
function stateful:combat/cleanup_loaded
function stateful:game/restore_rules
scoreboard players set stateful:RED sf1_tickets 0
scoreboard players set stateful:BLUE sf1_tickets 0
scoreboard players set #remaining sf1_rt 0
scoreboard players set #red_delta sf1_rt 0
scoreboard players set #blue_delta sf1_rt 0
data modify storage stateful:game roster set value []
title @a clear
bossbar set stateful:clock visible false
scoreboard objectives setdisplay sidebar
scoreboard players set #state sf1_rt 0
execute if score #verbose sfba_rt matches 1 run say [STATEFUL_EVENT] RESET IDLE
execute as @a[tag=sf2_test] run function stateful:champion/test/exit

scoreboard players set #phase sfui_rt 0
tag @a remove sfui_play
scoreboard players set @a sfui_ready 0
