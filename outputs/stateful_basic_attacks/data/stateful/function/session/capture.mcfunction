loot replace entity @s hotbar.8 loot stateful:internal/profile
data modify storage stateful:tmp entry set value {}
data modify storage stateful:tmp entry.name set from entity @s Inventory[{Slot:8b}].components."minecraft:profile".name
data modify storage stateful:tmp entry.uuid set from entity @s UUID
execute store result storage stateful:tmp entry.side int 1 run scoreboard players get @s sf1_side
execute unless data storage stateful:tmp entry.name run scoreboard players set #valid sf1_rt 0
execute if data storage stateful:tmp entry.name run data modify storage stateful:game roster append from storage stateful:tmp entry
item replace entity @s hotbar.8 with minecraft:air
