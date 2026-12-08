$scoreboard players operation #r sf3_rt = point.$(id) sf3_red
$scoreboard players operation #b sf3_rt = point.$(id) sf3_blue
$scoreboard players operation #owner sf3_rt = point.$(id) sf3_owner
$scoreboard players operation #progress sf3_rt = point.$(id) sf3_prog
scoreboard players set #solo sf3_rt 0
execute if score #r sf3_rt matches 1.. if score #b sf3_rt matches 0 run scoreboard players set #solo sf3_rt 1
execute if score #b sf3_rt matches 1.. if score #r sf3_rt matches 0 run scoreboard players set #solo sf3_rt 2
scoreboard players operation #speed sf3_rt = #rate1 sf3_rt
execute if score #solo sf3_rt matches 1 if score #r sf3_rt matches 2 run scoreboard players operation #speed sf3_rt = #rate2 sf3_rt
execute if score #solo sf3_rt matches 1 if score #r sf3_rt matches 3.. run scoreboard players operation #speed sf3_rt = #rate3 sf3_rt
execute if score #solo sf3_rt matches 2 if score #b sf3_rt matches 2 run scoreboard players operation #speed sf3_rt = #rate2 sf3_rt
execute if score #solo sf3_rt matches 2 if score #b sf3_rt matches 3.. run scoreboard players operation #speed sf3_rt = #rate3 sf3_rt
execute if score #solo sf3_rt matches 1 run scoreboard players operation #progress sf3_rt += #speed sf3_rt
execute if score #solo sf3_rt matches 2 run scoreboard players operation #progress sf3_rt -= #speed sf3_rt
execute if score #owner sf3_rt matches 1 if score #progress sf3_rt matches 1.. run scoreboard players set #progress sf3_rt 0
execute if score #owner sf3_rt matches 2 if score #progress sf3_rt matches ..-1 run scoreboard players set #progress sf3_rt 0
$execute if score #progress sf3_rt matches 14000.. run function stateful:point/capture {id:"$(id)",owner:1}
$execute if score #progress sf3_rt matches ..-14000 run function stateful:point/capture {id:"$(id)",owner:2}
$scoreboard players operation point.$(id) sf3_owner = #owner sf3_rt
$scoreboard players operation point.$(id) sf3_prog = #progress sf3_rt
$scoreboard players operation point.$(id) sf3_state = #owner sf3_rt
$execute unless score #progress sf3_rt matches 0 run scoreboard players set point.$(id) sf3_state 3
$execute if score #r sf3_rt matches 1.. if score #b sf3_rt matches 1.. run scoreboard players set point.$(id) sf3_state 4
