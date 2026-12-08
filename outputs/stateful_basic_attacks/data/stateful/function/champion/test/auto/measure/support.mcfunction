execute unless data storage stateful:lab {allowed:1b} run return fail
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.minecraft_max_health double 0.000001 run attribute @s minecraft:max_health get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.minecraft_movement_speed double 0.000001 run attribute @s minecraft:movement_speed get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.minecraft_armor double 0.000001 run attribute @s minecraft:armor get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.minecraft_knockback_resistance double 0.000001 run attribute @s minecraft:knockback_resistance get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.minecraft_attack_damage double 0.000001 run attribute @s minecraft:attack_damage get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.minecraft_attack_speed double 0.000001 run attribute @s minecraft:attack_speed get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.minecraft_entity_interaction_range double 0.000001 run attribute @s minecraft:entity_interaction_range get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.spell_power_arcane double 0.000001 run attribute @s spell_power:arcane get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.spell_power_fire double 0.000001 run attribute @s spell_power:fire get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.spell_power_frost double 0.000001 run attribute @s spell_power:frost get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.spell_power_healing double 0.000001 run attribute @s spell_power:healing get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.spell_power_haste double 0.000001 run attribute @s spell_power:haste get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.spell_power_critical_chance double 0.000001 run attribute @s spell_power:critical_chance get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.spell_power_critical_damage double 0.000001 run attribute @s spell_power:critical_damage get 1000000
execute as @a[tag=sf2_measurer] store result storage stateful:measurements support.spell_power_generic double 0.000001 run attribute @s spell_power:generic get 1000000
execute as @a[tag=sf2_measurer] run function stateful:champion/test/exit
tag @a[tag=sf2_measurer] remove sf2_measurer
say [SF2_TEST] STABILIZED EFFECTIVE STATS MEASURED
