execute unless data storage stateful:point_tmp queue[0] run return 0
function stateful:point/validate_one with storage stateful:point_tmp queue[0]
data remove storage stateful:point_tmp queue[0]
execute if data storage stateful:point_tmp queue[0] run function stateful:point/validate_queue
