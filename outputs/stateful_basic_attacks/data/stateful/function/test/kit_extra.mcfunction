execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:poison"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 poison: poison",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:slow"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 slow: slow",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:fire"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 fire: fire",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:shield"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 shield: shield",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:strength"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 strength: strength",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:cost"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 cost: cost",italic:false}] 1
give @s runes:arcane_stone[minecraft:custom_data={sf0:1b}] 32
