scoreboard players operation #mod sf3_rt = #clock sf1_rt
scoreboard players operation #mod sf3_rt %= #twenty sf1_rt
execute unless score #mod sf3_rt matches 0 run return 0
execute unless score #state sf1_rt matches 3 if score #debug sf3_rt matches 1.. run function stateful:point/preview
execute unless score #state sf1_rt matches 3 unless score #debug sf3_rt matches 1.. run function stateful:point/cleanup
execute if score #debug sf3_rt matches 1.. run scoreboard players remove #debug sf3_rt 20
