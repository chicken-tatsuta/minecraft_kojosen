execute if entity @s[tag=sf1_entity] run return 1
execute unless data storage stateful:tmp owners[0] run return 0
function stateful:combat/owner_match with storage stateful:tmp owners[0]
data remove storage stateful:tmp owners[0]
execute unless entity @s[tag=sf1_entity] if data storage stateful:tmp owners[0] run function stateful:combat/owner_queue
