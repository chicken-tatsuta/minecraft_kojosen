execute store success score @s sf1_owned run execute on origin if entity @s[tag=sf1_active]
execute if score @s sf1_owned matches 1 run return run function stateful:combat/register_entity
data modify storage stateful:tmp owners set from storage stateful:game roster
function stateful:combat/owner_queue
