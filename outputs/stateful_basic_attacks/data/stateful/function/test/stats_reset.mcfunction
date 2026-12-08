execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
attribute @s minecraft:max_health modifier remove stateful:phase0
attribute @s minecraft:armor modifier remove stateful:phase0
attribute @s minecraft:attack_damage modifier remove stateful:phase0
attribute @s minecraft:attack_speed modifier remove stateful:phase0
attribute @s minecraft:movement_speed modifier remove stateful:phase0
attribute @s minecraft:knockback_resistance modifier remove stateful:phase0
attribute @s minecraft:entity_interaction_range modifier remove stateful:phase0
attribute @s spell_power:arcane modifier remove stateful:phase0
attribute @s spell_power:fire modifier remove stateful:phase0
attribute @s spell_power:frost modifier remove stateful:phase0
attribute @s spell_power:healing modifier remove stateful:phase0
