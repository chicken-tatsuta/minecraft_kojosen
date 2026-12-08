execute unless score #phase sfui_rt matches 1 run return fail
scoreboard players set #phase sfui_rt 0
execute as @a[tag=sfui_play] run function stateful:team/leave
tag @a remove sfui_play
scoreboard players set @a sfui_ready 0
tellraw @a {text:"キャラ選択をキャンセルしました。/startで再開できます。",color:"gray"}
