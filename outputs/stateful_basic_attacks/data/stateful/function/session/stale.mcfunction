function stateful:champion/clear
spell_cooldown clear @s
effect clear @s
scoreboard players set @s sf1_wait 0
scoreboard players set @s sf1_due 0
scoreboard players operation @s sf1_seen = @s sf1_dead
scoreboard players operation @s sf1_epoch = #epoch sf1_rt
function stateful:field/to_lobby
function stateful:session/restore_mode
tag @s remove sf1_active
