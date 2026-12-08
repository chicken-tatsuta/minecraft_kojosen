execute if entity @s[tag=sf1_enrolled] run function stateful:team/leave
scoreboard players operation #side sfui_rt = #assign sfui_rt
scoreboard players set #two sfui_rt 2
scoreboard players operation #side sfui_rt %= #two sfui_rt
execute if score #side sfui_rt matches 0 run function stateful:team/join_red
execute if score #side sfui_rt matches 1 run function stateful:team/join_blue
scoreboard players add #assign sfui_rt 1
scoreboard players set @s sfui_ready 0
function stateful:champion/common/reset_choice
function stateful:field/to_lobby
gamemode spectator @s
scoreboard players operation @s sfui_epoch = #epoch sfui_rt
