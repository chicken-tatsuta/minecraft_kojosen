execute unless score @s sf2_pid matches 1.. run scoreboard players add #next sf2_rt 1
execute unless score @s sf2_pid matches 1.. run scoreboard players operation @s sf2_pid = #next sf2_rt
data modify storage stateful:tmp who set value {}
execute store result storage stateful:tmp who.pid int 1 run scoreboard players get @s sf2_pid
