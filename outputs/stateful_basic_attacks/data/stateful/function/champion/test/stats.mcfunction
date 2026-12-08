execute store result storage stateful:tmp stats.minecraft_max_health double 0.001 run attribute @s minecraft:max_health get 1000
tellraw @s [{"text": "minecraft:max_health = "}, {"nbt": "stats.minecraft_max_health", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.minecraft_movement_speed double 0.001 run attribute @s minecraft:movement_speed get 1000
tellraw @s [{"text": "minecraft:movement_speed = "}, {"nbt": "stats.minecraft_movement_speed", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.minecraft_armor double 0.001 run attribute @s minecraft:armor get 1000
tellraw @s [{"text": "minecraft:armor = "}, {"nbt": "stats.minecraft_armor", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.minecraft_knockback_resistance double 0.001 run attribute @s minecraft:knockback_resistance get 1000
tellraw @s [{"text": "minecraft:knockback_resistance = "}, {"nbt": "stats.minecraft_knockback_resistance", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.minecraft_attack_damage double 0.001 run attribute @s minecraft:attack_damage get 1000
tellraw @s [{"text": "minecraft:attack_damage = "}, {"nbt": "stats.minecraft_attack_damage", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.minecraft_attack_speed double 0.001 run attribute @s minecraft:attack_speed get 1000
tellraw @s [{"text": "minecraft:attack_speed = "}, {"nbt": "stats.minecraft_attack_speed", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.minecraft_entity_interaction_range double 0.001 run attribute @s minecraft:entity_interaction_range get 1000
tellraw @s [{"text": "minecraft:entity_interaction_range = "}, {"nbt": "stats.minecraft_entity_interaction_range", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.spell_power_arcane double 0.001 run attribute @s spell_power:arcane get 1000
tellraw @s [{"text": "spell_power:arcane = "}, {"nbt": "stats.spell_power_arcane", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.spell_power_fire double 0.001 run attribute @s spell_power:fire get 1000
tellraw @s [{"text": "spell_power:fire = "}, {"nbt": "stats.spell_power_fire", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.spell_power_frost double 0.001 run attribute @s spell_power:frost get 1000
tellraw @s [{"text": "spell_power:frost = "}, {"nbt": "stats.spell_power_frost", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.spell_power_healing double 0.001 run attribute @s spell_power:healing get 1000
tellraw @s [{"text": "spell_power:healing = "}, {"nbt": "stats.spell_power_healing", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.spell_power_haste double 0.001 run attribute @s spell_power:haste get 1000
tellraw @s [{"text": "spell_power:haste = "}, {"nbt": "stats.spell_power_haste", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.spell_power_critical_chance double 0.001 run attribute @s spell_power:critical_chance get 1000
tellraw @s [{"text": "spell_power:critical_chance = "}, {"nbt": "stats.spell_power_critical_chance", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.spell_power_critical_damage double 0.001 run attribute @s spell_power:critical_damage get 1000
tellraw @s [{"text": "spell_power:critical_damage = "}, {"nbt": "stats.spell_power_critical_damage", "storage": "stateful:tmp"}]
execute store result storage stateful:tmp stats.spell_power_generic double 0.001 run attribute @s spell_power:generic get 1000
tellraw @s [{"text": "spell_power:generic = "}, {"nbt": "stats.spell_power_generic", "storage": "stateful:tmp"}]
