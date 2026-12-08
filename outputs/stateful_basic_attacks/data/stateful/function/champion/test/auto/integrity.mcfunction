execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:champion/test/enter
function stateful:champion/select/mage
item replace entity @s inventory.0 from entity @s hotbar.1
function stateful:champion/common/reconcile
execute store result score #actual sf2_rt run clear @s *[minecraft:custom_data~{stateful_champion:1b}] 0
execute if score #actual sf2_rt matches 9 run say [SF2_TEST] duplicate_copy_removed PASS
execute unless score #actual sf2_rt matches 9 run say [SF2_TEST] duplicate_copy_removed FAIL
item replace entity @s hotbar.1 with minecraft:air
function stateful:champion/common/reconcile
execute store result score #actual sf2_rt run clear @s *[minecraft:custom_data~{stateful_champion:1b}] 0
execute if score #actual sf2_rt matches 9 run say [SF2_TEST] missing_skill_resupplied PASS
execute unless score #actual sf2_rt matches 9 run say [SF2_TEST] missing_skill_resupplied FAIL
item replace entity @s hotbar.2 with minecraft:diamond 1
function stateful:champion/common/reconcile
execute if items entity @s inventory.* minecraft:diamond run say [SF2_TEST] private_item_preserved_in_backpack PASS
execute unless items entity @s inventory.* minecraft:diamond run say [SF2_TEST] private_item_preserved_in_backpack FAIL
clear @s minecraft:diamond 1
function stateful:champion/test/exit
say [SF2_TEST] INTEGRITY SUITE COMPLETE
