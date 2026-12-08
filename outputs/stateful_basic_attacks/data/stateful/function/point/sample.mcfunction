scoreboard players set #red_owned sf3_rt 0
scoreboard players set #blue_owned sf3_rt 0
data modify storage stateful:points hud set value []
data modify storage stateful:point_tmp queue set from storage stateful:points ids
function stateful:point/sample_queue
