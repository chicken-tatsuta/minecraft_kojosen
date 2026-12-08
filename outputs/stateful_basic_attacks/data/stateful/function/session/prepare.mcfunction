tag @s add sf1_active
scoreboard players operation @s sf1_epoch = #epoch sf1_rt
scoreboard players add @s sf1_dead 0
scoreboard players operation @s sf1_seen = @s sf1_dead
scoreboard players set @s sf1_wait 0
scoreboard players set @s sf1_due 0
gamemode spectator @s
function stateful:field/to_lobby
