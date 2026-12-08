scoreboard players set #valid sf1_rt 1
execute unless data storage stateful:field red_spawn.pitch run scoreboard players set #valid sf1_rt 0
execute unless data storage stateful:field blue_spawn.pitch run scoreboard players set #valid sf1_rt 0
execute unless data storage stateful:field lobby.pitch run scoreboard players set #valid sf1_rt 0
execute unless data storage stateful:field spectator.pitch run scoreboard players set #valid sf1_rt 0
scoreboard players set #red_count sf1_rt 0
scoreboard players set #blue_count sf1_rt 0
execute as @a[tag=sf1_enrolled,team=stateful_red] run scoreboard players add #red_count sf1_rt 1
execute as @a[tag=sf1_enrolled,team=stateful_blue] run scoreboard players add #blue_count sf1_rt 1
execute unless score #test sf1_cfg matches 1 unless score #red_count sf1_rt = #size sf1_cfg run scoreboard players set #valid sf1_rt 0
execute unless score #test sf1_cfg matches 1 unless score #blue_count sf1_rt = #size sf1_cfg run scoreboard players set #valid sf1_rt 0
scoreboard players operation #total sf1_rt = #red_count sf1_rt
scoreboard players operation #total sf1_rt += #blue_count sf1_rt
execute if score #total sf1_rt matches ..0 run scoreboard players set #valid sf1_rt 0
execute if score #red_count sf1_rt > #size sf1_cfg run scoreboard players set #valid sf1_rt 0
execute if score #blue_count sf1_rt > #size sf1_cfg run scoreboard players set #valid sf1_rt 0
execute as @a[tag=sf1_enrolled] run function stateful:game/validate_player
function stateful:point/validate
execute unless score #guard_loaded sfba_rt matches 1 run scoreboard players set #valid sf1_rt 0
execute unless score #guard_loaded sfba_rt matches 1 run tellraw @a {text:"STATEFUL Basic Attack Guardが必要です。開始を中止しました。",color:"red"}
