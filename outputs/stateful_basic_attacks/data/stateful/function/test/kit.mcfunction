execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:bolt"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 bolt: 単体・ノックバック",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:aoe"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 aoe: 範囲攻撃",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:melee"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 melee: 近接",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:blink"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 blink: 瞬間移動",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:root"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 root: 拘束",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:defense"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 defense: 自己防御",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:heal"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 heal: 味方回復",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:buff"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 buff: 支援設置",italic:false}] 1
give @s minecraft:wooden_sword[spell_engine:spell_container={access:"CONTAINED",spell_ids:["stateful:summon"]},minecraft:custom_data={sf0:1b},minecraft:custom_name={text:"SF0 summon: 召喚",italic:false}] 1
