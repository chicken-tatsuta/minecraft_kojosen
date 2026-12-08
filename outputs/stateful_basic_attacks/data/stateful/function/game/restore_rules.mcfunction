execute if score #rules_saved sf1_rt matches 1 if score #old_respawn sf1_rt matches 0 run gamerule minecraft:immediate_respawn false
execute if score #rules_saved sf1_rt matches 1 if score #old_respawn sf1_rt matches 1 run gamerule minecraft:immediate_respawn true
execute if score #rules_saved sf1_rt matches 1 if score #old_keep sf1_rt matches 0 run gamerule minecraft:keep_inventory false
execute if score #rules_saved sf1_rt matches 1 if score #old_keep sf1_rt matches 1 run gamerule minecraft:keep_inventory true
execute if score #rules_saved sf1_rt matches 1 if score #old_pvp sf1_rt matches 0 run gamerule minecraft:pvp false
execute if score #rules_saved sf1_rt matches 1 if score #old_pvp sf1_rt matches 1 run gamerule minecraft:pvp true
scoreboard players set #rules_saved sf1_rt 0
