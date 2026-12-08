execute if score #state sf1_rt matches 4 run function stateful:game/reset
execute unless score #state sf1_rt matches 0 run return fail
execute unless score #phase sfui_rt matches 0 run return fail
function stateful:config/two_points
function stateful:config/score_race
function stateful:config/free_roles
function stateful:config/apply
scoreboard players set #valid sfui_rt 1
scoreboard players set #count sfui_rt 0
execute as @a[tag=!sfui_exclude] run scoreboard players add #count sfui_rt 1
execute unless score #test sf1_cfg matches 1 unless score #count sfui_rt matches 6 run scoreboard players set #valid sfui_rt 0
execute unless score #count sfui_rt matches 1..6 run scoreboard players set #valid sfui_rt 0
execute as @a[tag=!sfui_exclude] run function stateful:flow/preflight
execute unless data storage stateful:field red_spawn.pitch run scoreboard players set #valid sfui_rt 0
execute unless data storage stateful:field blue_spawn.pitch run scoreboard players set #valid sfui_rt 0
execute unless data storage stateful:field lobby.pitch run scoreboard players set #valid sfui_rt 0
execute unless data storage stateful:field spectator.pitch run scoreboard players set #valid sfui_rt 0
function stateful:point/validate
execute unless score #valid sf3_rt matches 1 run scoreboard players set #valid sfui_rt 0
execute if score #enabled sf3_rt matches 1 unless data storage stateful:points points.a{registered:1} run scoreboard players set #valid sfui_rt 0
execute if score #enabled sf3_rt matches 1 unless data storage stateful:points points.b{registered:1} run scoreboard players set #valid sfui_rt 0
execute unless score #guard_loaded sfba_rt matches 1 run scoreboard players set #valid sfui_rt 0
execute unless score #valid sfui_rt matches 1 run tellraw @a {text:"開始できません：通常は6人必要です。私物・状態効果を外し、試験モードを退出し、4スポーンと拠点A/Bを登録してください。",color:"red"}
execute unless score #valid sfui_rt matches 1 run return fail
scoreboard players add #epoch sfui_rt 1
scoreboard players operation #expected sfui_rt = #count sfui_rt
scoreboard players set #assign sfui_rt 0
scoreboard players set #timer sfui_rt 3600
tag @a[tag=!sfui_exclude] add sfui_play
execute as @a[tag=sfui_play,tag=sf1_enrolled] run function stateful:team/leave
execute as @a[tag=sfui_play] run function stateful:flow/enroll
scoreboard players set #phase sfui_rt 1
tellraw @a[tag=sfui_play] {text:"キャラを選択して準備完了を押してください。/sf menu で選択画面を開けます。",color:"gold"}
