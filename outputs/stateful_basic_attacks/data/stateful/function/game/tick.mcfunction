scoreboard players add #clock sf1_rt 1
execute as @a[tag=sf1_active] unless score @s sf1_epoch = #epoch sf1_rt run function stateful:session/stale
execute if score #state sf1_rt matches 1..4 as @a[tag=!sf1_active,tag=!sf1_watch] run function stateful:session/watch
execute if score #state sf1_rt matches 1..4 as @a[tag=sf1_watch,gamemode=!spectator] run gamemode spectator @s
execute if score #state sf1_rt matches 2 run function stateful:game/countdown
execute if score #state sf1_rt matches 3 run function stateful:game/running
execute unless score #state sf1_rt matches 1..3 as @a[tag=sf1_active] run function stateful:session/finish
execute unless score #state sf1_rt matches 1..3 run function stateful:combat/cleanup_loaded
function stateful:champion/common/tick
function stateful:point/idle_tick
execute if score #state sf1_rt matches 0 if score #clock sf1_rt matches 20.. run function stateful:champion/test/ai_cleanup

function stateful:flow/tick
