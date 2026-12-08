scoreboard objectives add sfui_rt dummy
scoreboard objectives add sfui_ready dummy
execute unless score #phase sfui_rt matches 0..3 run scoreboard players set #phase sfui_rt 0
scoreboard objectives add sfui_epoch dummy
scoreboard players add #epoch sfui_rt 0
