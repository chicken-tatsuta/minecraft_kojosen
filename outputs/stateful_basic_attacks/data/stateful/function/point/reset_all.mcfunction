scoreboard players set #red_debt sf3_rt 0
scoreboard players set #blue_debt sf3_rt 0
scoreboard players set #step sf3_rt 0
scoreboard players set #red_owned sf3_rt 0
scoreboard players set #blue_owned sf3_rt 0
data modify storage stateful:point_tmp queue set from storage stateful:points ids
function stateful:point/reset_queue
scoreboard players set #pressure_clock sf3_rt 0
