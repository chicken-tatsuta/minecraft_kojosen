execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
attribute @s minecraft:max_health get
attribute @s minecraft:armor get
attribute @s minecraft:attack_damage get
attribute @s minecraft:attack_speed get
attribute @s minecraft:movement_speed get
attribute @s minecraft:knockback_resistance get
attribute @s minecraft:entity_interaction_range get
attribute @s spell_power:arcane get
attribute @s spell_power:fire get
attribute @s spell_power:frost get
attribute @s spell_power:healing get
