function stateful:champion/common/identify
execute store result storage stateful:tmp who.role int 1 run scoreboard players get @s sf2_role
execute store result storage stateful:tmp who.gen int 1 run scoreboard players get @s sf2_gen
scoreboard players set #valid_kit sf2_rt 1
function stateful:champion/common/check_kit with storage stateful:tmp who
execute unless score #valid_kit sf2_rt matches 1 run function stateful:champion/common/resupply
