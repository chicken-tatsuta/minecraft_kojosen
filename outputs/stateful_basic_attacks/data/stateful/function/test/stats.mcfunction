execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
attribute @s minecraft:max_health modifier add stateful:phase0 20 add_value
attribute @s minecraft:armor modifier add stateful:phase0 8 add_value
attribute @s minecraft:attack_damage modifier add stateful:phase0 3 add_value
attribute @s minecraft:attack_speed modifier add stateful:phase0 1 add_value
attribute @s minecraft:movement_speed modifier add stateful:phase0 0.03 add_value
attribute @s minecraft:knockback_resistance modifier add stateful:phase0 0.5 add_value
attribute @s minecraft:entity_interaction_range modifier add stateful:phase0 1 add_value
attribute @s spell_power:arcane modifier add stateful:phase0 4 add_value
attribute @s spell_power:fire modifier add stateful:phase0 4 add_value
attribute @s spell_power:frost modifier add stateful:phase0 4 add_value
attribute @s spell_power:healing modifier add stateful:phase0 4 add_value
function stateful:test/heal
