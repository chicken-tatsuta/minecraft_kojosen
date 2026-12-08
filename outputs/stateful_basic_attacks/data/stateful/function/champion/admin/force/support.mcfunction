execute unless entity @s[tag=sf1_active] unless entity @s[tag=sf2_test] run return fail
function stateful:champion/clear
scoreboard players set @s sf2_role 4
scoreboard players operation @s sf2_locked = @s sf2_role
function stateful:champion/common/register
function stateful:champion/loadout
effect clear @s
effect give @s minecraft:instant_health 1 10 true
function stateful:champion/status
execute if score @s sf2_role matches 1 run function stateful:champion/assassin/passives
execute if score @s sf2_role matches 2 run function stateful:champion/mage/passives
execute if score @s sf2_role matches 3 run function stateful:champion/tank/passives
execute if score @s sf2_role matches 4 run function stateful:champion/support/passives
