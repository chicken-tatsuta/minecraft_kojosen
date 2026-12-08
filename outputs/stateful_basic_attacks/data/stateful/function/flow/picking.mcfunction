scoreboard players remove #timer sfui_rt 1
scoreboard players set #online sfui_rt 0
scoreboard players set #ready sfui_rt 0
execute as @a[tag=sfui_play] run scoreboard players add #online sfui_rt 1
execute as @a[tag=sfui_play,scores={sfui_ready=1,sf2_role=1..4}] run scoreboard players add #ready sfui_rt 1
execute if score #timer sfui_rt matches ..0 run return run function stateful:flow/cancel
execute if score #online sfui_rt = #expected sfui_rt if score #ready sfui_rt = #expected sfui_rt run function stateful:flow/commit
