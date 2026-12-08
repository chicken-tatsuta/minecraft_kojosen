scoreboard players operation #choice sf2_rt = @s sf2_pick
scoreboard players set @s sf2_pick 0
execute if score #choice sf2_rt matches 1 run function stateful:champion/select/assassin
execute if score #choice sf2_rt matches 2 run function stateful:champion/select/mage
execute if score #choice sf2_rt matches 3 run function stateful:champion/select/tank
execute if score #choice sf2_rt matches 4 run function stateful:champion/select/support
