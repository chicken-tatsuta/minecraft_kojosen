execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[type=minecraft:player] run return fail
data modify storage stateful:field blue_spawn set value {}
data modify storage stateful:field blue_spawn.dim set from entity @s Dimension
data modify storage stateful:field blue_spawn.x set from entity @s Pos[0]
data modify storage stateful:field blue_spawn.y set from entity @s Pos[1]
data modify storage stateful:field blue_spawn.z set from entity @s Pos[2]
data modify storage stateful:field blue_spawn.yaw set from entity @s Rotation[0]
data modify storage stateful:field blue_spawn.pitch set from entity @s Rotation[1]
tellraw @s {"text":"Saved blue_spawn","color":"green"}
