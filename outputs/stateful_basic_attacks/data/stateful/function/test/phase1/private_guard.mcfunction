execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
execute as @a[name=SF1_R2] run function stateful:team/leave
give @a[name=SF1_R2] minecraft:diamond 1
execute as @a[name=SF1_R2] run function stateful:team/join_red
execute unless entity @a[name=SF1_R2,tag=sf1_enrolled] run say [SF1_TEST] private_inventory_join_blocked PASS
execute if entity @a[name=SF1_R2,tag=sf1_enrolled] run say [SF1_TEST] private_inventory_join_blocked FAIL
execute if items entity @a[name=SF1_R2,limit=1] hotbar.* minecraft:diamond run say [SF1_TEST] private_inventory_preserved PASS
execute unless items entity @a[name=SF1_R2,limit=1] hotbar.* minecraft:diamond run say [SF1_TEST] private_inventory_preserved FAIL
clear @a[name=SF1_R2] minecraft:diamond 1
execute as @a[name=SF1_R2] run function stateful:team/join_red
