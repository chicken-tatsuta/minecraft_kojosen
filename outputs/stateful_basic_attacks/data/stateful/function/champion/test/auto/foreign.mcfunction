execute unless data storage stateful:lab {allowed:1b} run return fail
execute as @a[name=S2_Test] run function stateful:champion/test/enter
execute as @a[name=S2_Test] run function stateful:champion/select/mage
execute as @a[name=S2_Thief] run function stateful:champion/test/enter
execute as @a[name=S2_Thief] run function stateful:champion/select/tank
item replace entity S2_Thief hotbar.1 from entity S2_Test hotbar.1
execute as @a[name=S2_Thief] run function stateful:champion/common/reconcile
execute if items entity @a[name=S2_Thief,limit=1] hotbar.1 minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:champion/tank/sweep"]}] run say [SF2_TEST] foreign_role_item_replaced PASS
execute unless items entity @a[name=S2_Thief,limit=1] hotbar.1 minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:champion/tank/sweep"]}] run say [SF2_TEST] foreign_role_item_replaced FAIL
summon minecraft:item 0 -60 20 {Tags:["sf2_probe_drop"],Item:{id:"minecraft:stone",count:1}}
data modify entity @e[tag=sf2_probe_drop,limit=1] Item set from entity S2_Test Inventory[{Slot:1b}]
function stateful:champion/common/remove_drops
execute unless entity @e[tag=sf2_probe_drop] run say [SF2_TEST] dropped_skill_removed PASS
execute if entity @e[tag=sf2_probe_drop] run say [SF2_TEST] dropped_skill_removed FAIL
execute as @a[name=S2_Test] run function stateful:champion/test/exit
execute as @a[name=S2_Thief] run function stateful:champion/test/exit
