execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[type=minecraft:player] run return fail
data modify storage stateful:field lobby set value {}
data modify storage stateful:field lobby.dim set from entity @s Dimension
data modify storage stateful:field lobby.x set from entity @s Pos[0]
data modify storage stateful:field lobby.y set from entity @s Pos[1]
data modify storage stateful:field lobby.z set from entity @s Pos[2]
data modify storage stateful:field lobby.yaw set from entity @s Rotation[0]
data modify storage stateful:field lobby.pitch set from entity @s Rotation[1]
tellraw @s {"text":"Saved lobby","color":"green"}
