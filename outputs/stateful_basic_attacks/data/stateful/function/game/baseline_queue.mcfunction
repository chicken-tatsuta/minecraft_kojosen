execute unless data storage stateful:tmp baseline_queue[0] run return 0
function stateful:game/baseline_player with storage stateful:tmp baseline_queue[0]
data remove storage stateful:tmp baseline_queue[0]
execute if data storage stateful:tmp baseline_queue[0] run function stateful:game/baseline_queue
