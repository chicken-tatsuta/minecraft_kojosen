execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:champion/test/enter
function stateful:champion/select/support
item replace entity @s weapon.offhand with minecraft:book
item replace entity @s hotbar.5 with minecraft:diamond
function stateful:champion/common/reconcile
execute unless items entity @s weapon.offhand * run say [SF2_TEST] offhand_removed_from_skill_sources PASS
execute if items entity @s weapon.offhand * run say [SF2_TEST] offhand_removed_from_skill_sources FAIL
execute unless items entity @s hotbar.5 * run say [SF2_TEST] reserve_slots_kept_empty PASS
execute if items entity @s hotbar.5 * run say [SF2_TEST] reserve_slots_kept_empty FAIL
execute if items entity @s inventory.* minecraft:book run say [SF2_TEST] offhand_private_book_preserved PASS
execute unless items entity @s inventory.* minecraft:book run say [SF2_TEST] offhand_private_book_preserved FAIL
execute if items entity @s inventory.* minecraft:diamond run say [SF2_TEST] reserve_private_item_preserved PASS
execute unless items entity @s inventory.* minecraft:diamond run say [SF2_TEST] reserve_private_item_preserved FAIL
clear @s minecraft:book 1
clear @s minecraft:diamond 1
function stateful:champion/test/exit
