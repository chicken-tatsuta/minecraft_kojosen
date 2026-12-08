$execute unless data storage stateful:points points.$(id){registered:1,enabled:1} run return 0
$data modify storage stateful:point_tmp visual set from storage stateful:points points.$(id)
data modify storage stateful:point_tmp visual.color set value "white"
data modify storage stateful:point_tmp visual.block set value "minecraft:light_gray_stained_glass"
data modify storage stateful:point_tmp visual.percent set value 0
function stateful:point/render with storage stateful:point_tmp visual
