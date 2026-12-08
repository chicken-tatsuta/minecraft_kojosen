execute unless data storage stateful:point_tmp dimensions[0] run return 0
function stateful:point/cleanup_dim with storage stateful:point_tmp dimensions[0]
data remove storage stateful:point_tmp dimensions[0]
execute if data storage stateful:point_tmp dimensions[0] run function stateful:point/cleanup_queue
