scoreboard players set #empty sf1_rt 1
execute if data entity @s Inventory[0] run scoreboard players set #empty sf1_rt 0
execute if items entity @s armor.* * run scoreboard players set #empty sf1_rt 0
execute if items entity @s weapon.offhand * run scoreboard players set #empty sf1_rt 0
execute if score #empty sf1_rt matches 0 run tellraw @s {"text":"Inventory/armor/offhand must be empty. Store private items first.","color":"red"}
