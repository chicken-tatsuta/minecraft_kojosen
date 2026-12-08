function stateful:champion/common/protect_private
execute unless score #safe sf2_rt matches 1 run gamemode spectator @s
execute unless score #safe sf2_rt matches 1 run return fail
clear @s *[minecraft:custom_data~{stateful_champion:1b}]
scoreboard players add @s sf2_gen 1
function stateful:champion/common/identify
execute store result storage stateful:tmp who.gen int 1 run scoreboard players get @s sf2_gen
execute if score @s sf2_role matches 1 run function stateful:champion/assassin/items with storage stateful:tmp who
execute if score @s sf2_role matches 2 run function stateful:champion/mage/items with storage stateful:tmp who
execute if score @s sf2_role matches 3 run function stateful:champion/tank/items with storage stateful:tmp who
execute if score @s sf2_role matches 4 run function stateful:champion/support/items with storage stateful:tmp who
