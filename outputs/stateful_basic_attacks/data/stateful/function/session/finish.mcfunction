function stateful:champion/clear
spell_cooldown clear @s
effect clear @s
scoreboard players set @s sf1_wait 0
scoreboard players set @s sf1_due 0
gamemode spectator @s
function stateful:field/to_lobby
tag @s remove sf1_active
