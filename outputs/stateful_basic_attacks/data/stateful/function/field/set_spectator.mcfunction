execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[type=minecraft:player] run return fail
data modify storage stateful:field spectator set value {}
data modify storage stateful:field spectator.dim set from entity @s Dimension
data modify storage stateful:field spectator.x set from entity @s Pos[0]
data modify storage stateful:field spectator.y set from entity @s Pos[1]
data modify storage stateful:field spectator.z set from entity @s Pos[2]
data modify storage stateful:field spectator.yaw set from entity @s Rotation[0]
data modify storage stateful:field spectator.pitch set from entity @s Rotation[1]
tellraw @s {"text":"Saved spectator","color":"green"}
