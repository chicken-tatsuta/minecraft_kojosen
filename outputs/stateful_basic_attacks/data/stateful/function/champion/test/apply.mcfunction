execute unless entity @s[tag=sf2_test] run return fail
function stateful:champion/clear
function stateful:champion/loadout
effect clear @s
effect give @s minecraft:instant_health 1 10 true
effect give @s minecraft:saturation 1 10 true
spell_cooldown clear @s
execute if score @s sf2_role matches 1 run function stateful:champion/assassin/passives
execute if score @s sf2_role matches 2 run function stateful:champion/mage/passives
execute if score @s sf2_role matches 3 run function stateful:champion/tank/passives
execute if score @s sf2_role matches 4 run function stateful:champion/support/passives
