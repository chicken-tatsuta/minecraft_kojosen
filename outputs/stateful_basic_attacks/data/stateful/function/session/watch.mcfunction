execute unless entity @s[tag=sf1_enrolled] store result score @s sf1_mode run data get entity @s playerGameType
tag @s add sf1_watch
gamemode spectator @s
function stateful:field/to_spectator
