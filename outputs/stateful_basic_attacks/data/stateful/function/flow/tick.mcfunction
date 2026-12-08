execute as @a[tag=sfui_play] unless score @s sfui_epoch = #epoch sfui_rt run function stateful:flow/expire
execute if score #phase sfui_rt matches 0 as @a[tag=sfui_play] run function stateful:flow/expire
execute if score #phase sfui_rt matches 1 run function stateful:flow/picking
execute if score #phase sfui_rt matches 2 if score #state sf1_rt matches 4 run scoreboard players set #phase sfui_rt 3
execute if score #phase sfui_rt matches 2 if score #state sf1_rt matches 0 run scoreboard players set #phase sfui_rt 0
