execute unless data storage stateful:tmp queue[0] run return 0
function stateful:game/poll_player with storage stateful:tmp queue[0]
data remove storage stateful:tmp queue[0]
execute if data storage stateful:tmp queue[0] run function stateful:game/poll_queue
