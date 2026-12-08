execute as @e[type=spell_engine:spell_projectile,tag=!sf1_entity,nbt={"Spell.ID":"stateful:mage/basic_attack"}] run function stateful:combat/consider
execute as @e[type=spell_engine:spell_projectile,tag=!sf1_entity,nbt={"Spell.ID":"stateful:support/basic_attack"}] run function stateful:combat/consider
execute as @e[type=spell_engine:spell_projectile,tag=!sf1_entity,nbt={"Spell.ID":"stateful:champion/mage/bolt"}] run function stateful:combat/consider
execute as @e[type=spell_engine:spell_projectile,tag=!sf1_entity,nbt={"Spell.ID":"stateful:champion/mage/ultimate"}] run function stateful:combat/consider
execute as @e[type=spell_engine:spell_projectile,tag=!sf1_entity,nbt={"Spell.ID":"stateful:champion/tank/net"}] run function stateful:combat/consider
execute as @e[type=spell_engine:spell_projectile,tag=!sf1_entity,nbt={"Spell.ID":"stateful:champion/support/bolt"}] run function stateful:combat/consider
execute as @e[type=spell_engine:spell_projectile,tag=!sf1_entity,nbt={"Spell.ID":"stateful:phase1/bolt"}] run function stateful:combat/consider
kill @e[tag=sf1_entity]
kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{stateful_match:1b}}}}]
