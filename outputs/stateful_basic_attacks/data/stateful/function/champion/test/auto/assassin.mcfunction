execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:champion/select/assassin
execute store result score #actual sf2_rt run attribute @s minecraft:max_health get 1000
execute if score #actual sf2_rt matches 16000 run say [SF2_TEST] assassin_max_health PASS
execute unless score #actual sf2_rt matches 16000 run say [SF2_TEST] assassin_max_health FAIL
execute store result score #actual sf2_rt run attribute @s minecraft:movement_speed get 1000
execute if score #actual sf2_rt matches 120 run say [SF2_TEST] assassin_movement_speed PASS
execute unless score #actual sf2_rt matches 120 run say [SF2_TEST] assassin_movement_speed FAIL
execute store result score #actual sf2_rt run attribute @s minecraft:armor get 1000
execute if score #actual sf2_rt matches 2000 run say [SF2_TEST] assassin_armor PASS
execute unless score #actual sf2_rt matches 2000 run say [SF2_TEST] assassin_armor FAIL
execute store result score #actual sf2_rt run attribute @s minecraft:knockback_resistance get 1000
execute if score #actual sf2_rt matches 0 run say [SF2_TEST] assassin_knockback_resistance PASS
execute unless score #actual sf2_rt matches 0 run say [SF2_TEST] assassin_knockback_resistance FAIL
function stateful:champion/common/identify
execute store result storage stateful:tmp who.role int 1 run scoreboard players get @s sf2_role
execute store result storage stateful:tmp who.gen int 1 run scoreboard players get @s sf2_gen
scoreboard players set #valid_kit sf2_rt 1
function stateful:champion/common/check_kit with storage stateful:tmp who
execute if score #valid_kit sf2_rt matches 1 run say [SF2_TEST] assassin_kit_owner_slots PASS
execute unless score #valid_kit sf2_rt matches 1 run say [SF2_TEST] assassin_kit_owner_slots FAIL
