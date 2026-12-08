execute unless score #enabled sf3_rt matches 1 run return 0
scoreboard players add #step sf3_rt 1
execute unless score #step sf3_rt matches 5.. run return 0
scoreboard players set #step sf3_rt 0
scoreboard players operation #visual sf3_rt = #clock sf1_rt
scoreboard players operation #visual sf3_rt %= #twenty sf1_rt
execute if score #visual sf3_rt matches 0 run scoreboard players set #visual sf3_rt 1
execute unless score #visual sf3_rt matches 1 run scoreboard players set #visual sf3_rt 0
function stateful:point/sample
function stateful:point/bleed
