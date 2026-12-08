execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
give @s minecraft:stone_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:bolt"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 bolt: CD duplicate",italic:false}] 1
