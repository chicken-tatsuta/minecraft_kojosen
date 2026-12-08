execute unless data storage stateful:lab {allowed:1b} run return fail
execute if entity @a[name=SF1_Red,gamemode=adventure,scores={sf1_wait=0}] run say [SF1_TEST] respawn_after_8s PASS
execute unless entity @a[name=SF1_Red,gamemode=adventure,scores={sf1_wait=0}] run say [SF1_TEST] respawn_after_8s FAIL
execute if items entity @a[name=SF1_Red,limit=1] armor.chest minecraft:iron_chestplate[minecraft:custom_data~{stateful_match:1b}] run say [SF1_TEST] respawn_loadout_restored PASS
execute unless items entity @a[name=SF1_Red,limit=1] armor.chest minecraft:iron_chestplate[minecraft:custom_data~{stateful_match:1b}] run say [SF1_TEST] respawn_loadout_restored FAIL
execute if entity @a[name=SF1_Red,nbt={Health:20.0f}] run say [SF1_TEST] respawn_health_full PASS
execute unless entity @a[name=SF1_Red,nbt={Health:20.0f}] run say [SF1_TEST] respawn_health_full FAIL
execute store result score #private_base sf1_rt run attribute SF1_R2 minecraft:max_health get
attribute SF1_R2 minecraft:max_health modifier add stateful:test_private 3 add_value
attribute SF1_R2 minecraft:max_health modifier add stateful:match 20 add_value
function stateful:game/reset
scoreboard players add #private_base sf1_rt 3
execute store result score #private_after sf1_rt run attribute SF1_R2 minecraft:max_health get
execute if score #private_after sf1_rt = #private_base sf1_rt run say [SF1_TEST] reset_private_attribute_preserved PASS
execute unless score #private_after sf1_rt = #private_base sf1_rt run say [SF1_TEST] reset_private_attribute_preserved FAIL
attribute SF1_R2 minecraft:max_health modifier remove stateful:test_private
function stateful:test/phase1/private_guard
function stateful:config/defaults
function stateful:test/phase1/test_mode
say [SF1_TEST] TIMING AND PRIVATE ITEM TEST COMPLETE
