$execute store result storage stateful:baselines players.p$(pid).minecraft_max_health double 0.000001 run attribute @s minecraft:max_health base get 1000000
$data modify storage stateful:baselines players.p$(pid).minecraft_max_health set from entity @s attributes[{id:"minecraft:max_health"}].base
$execute store result storage stateful:baselines players.p$(pid).minecraft_movement_speed double 0.000001 run attribute @s minecraft:movement_speed base get 1000000
$data modify storage stateful:baselines players.p$(pid).minecraft_movement_speed set from entity @s attributes[{id:"minecraft:movement_speed"}].base
$execute store result storage stateful:baselines players.p$(pid).minecraft_armor double 0.000001 run attribute @s minecraft:armor base get 1000000
$data modify storage stateful:baselines players.p$(pid).minecraft_armor set from entity @s attributes[{id:"minecraft:armor"}].base
$execute store result storage stateful:baselines players.p$(pid).minecraft_knockback_resistance double 0.000001 run attribute @s minecraft:knockback_resistance base get 1000000
$data modify storage stateful:baselines players.p$(pid).minecraft_knockback_resistance set from entity @s attributes[{id:"minecraft:knockback_resistance"}].base
$execute store result storage stateful:baselines players.p$(pid).minecraft_attack_damage double 0.000001 run attribute @s minecraft:attack_damage base get 1000000
$data modify storage stateful:baselines players.p$(pid).minecraft_attack_damage set from entity @s attributes[{id:"minecraft:attack_damage"}].base
$execute store result storage stateful:baselines players.p$(pid).minecraft_attack_speed double 0.000001 run attribute @s minecraft:attack_speed base get 1000000
$data modify storage stateful:baselines players.p$(pid).minecraft_attack_speed set from entity @s attributes[{id:"minecraft:attack_speed"}].base
$execute store result storage stateful:baselines players.p$(pid).minecraft_entity_interaction_range double 0.000001 run attribute @s minecraft:entity_interaction_range base get 1000000
$data modify storage stateful:baselines players.p$(pid).minecraft_entity_interaction_range set from entity @s attributes[{id:"minecraft:entity_interaction_range"}].base
$execute store result storage stateful:baselines players.p$(pid).spell_power_arcane double 0.000001 run attribute @s spell_power:arcane base get 1000000
$data modify storage stateful:baselines players.p$(pid).spell_power_arcane set from entity @s attributes[{id:"spell_power:arcane"}].base
$execute store result storage stateful:baselines players.p$(pid).spell_power_fire double 0.000001 run attribute @s spell_power:fire base get 1000000
$data modify storage stateful:baselines players.p$(pid).spell_power_fire set from entity @s attributes[{id:"spell_power:fire"}].base
$execute store result storage stateful:baselines players.p$(pid).spell_power_frost double 0.000001 run attribute @s spell_power:frost base get 1000000
$data modify storage stateful:baselines players.p$(pid).spell_power_frost set from entity @s attributes[{id:"spell_power:frost"}].base
$execute store result storage stateful:baselines players.p$(pid).spell_power_healing double 0.000001 run attribute @s spell_power:healing base get 1000000
$data modify storage stateful:baselines players.p$(pid).spell_power_healing set from entity @s attributes[{id:"spell_power:healing"}].base
$execute store result storage stateful:baselines players.p$(pid).spell_power_haste double 0.000001 run attribute @s spell_power:haste base get 1000000
$data modify storage stateful:baselines players.p$(pid).spell_power_haste set from entity @s attributes[{id:"spell_power:haste"}].base
$execute store result storage stateful:baselines players.p$(pid).spell_power_critical_chance double 0.000001 run attribute @s spell_power:critical_chance base get 1000000
$data modify storage stateful:baselines players.p$(pid).spell_power_critical_chance set from entity @s attributes[{id:"spell_power:critical_chance"}].base
$execute store result storage stateful:baselines players.p$(pid).spell_power_critical_damage double 0.000001 run attribute @s spell_power:critical_damage base get 1000000
$data modify storage stateful:baselines players.p$(pid).spell_power_critical_damage set from entity @s attributes[{id:"spell_power:critical_damage"}].base
$execute store result storage stateful:baselines players.p$(pid).spell_power_generic double 0.000001 run attribute @s spell_power:generic base get 1000000
$data modify storage stateful:baselines players.p$(pid).spell_power_generic set from entity @s attributes[{id:"spell_power:generic"}].base
