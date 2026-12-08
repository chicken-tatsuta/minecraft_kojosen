execute unless score #state sf1_rt matches 3 run return fail
execute unless score @s sf1_epoch = #epoch sf1_rt run return fail
scoreboard players operation @s sf1_seen = @s sf1_dead
scoreboard players set @s sf1_wait 0
scoreboard players set @s sf1_due 0
execute if score @s sf1_side matches 1 run team join stateful_red @s
execute if score @s sf1_side matches 2 run team join stateful_blue @s
function stateful:champion/clear
function stateful:champion/loadout
effect clear @s
effect give @s minecraft:instant_health 1 10 true
effect give @s minecraft:saturation 1 10 true
spell_cooldown clear @s
function stateful:field/to_team
gamemode adventure @s
title @s actionbar {"text":"Respawned","color":"green"}
execute if score @s sf2_role matches 1 run function stateful:champion/assassin/passives
execute if score @s sf2_role matches 2 run function stateful:champion/mage/passives
execute if score @s sf2_role matches 3 run function stateful:champion/tank/passives
execute if score @s sf2_role matches 4 run function stateful:champion/support/passives
