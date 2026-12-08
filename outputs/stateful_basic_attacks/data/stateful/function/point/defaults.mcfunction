data modify storage stateful:points config set value {enabled:1,capture_one_ticks:200,capture_two_ticks:140,capture_three_ticks:100,number_bonus:1,bleed_interval_ticks:100,bleed_amount:1}
data modify storage stateful:points ids set value [{id:"a"},{id:"b"}]
data modify storage stateful:points dimensions set value [{dim:"minecraft:overworld"}]
data modify storage stateful:points points set value {a:{id:"a",name:"A",enabled:1,registered:0,radius:6.0,height:3.0},b:{id:"b",name:"B",enabled:1,registered:0,radius:6.0,height:3.0},c:{id:"c",name:"C",enabled:0,registered:0,radius:6.0,height:3.0}}
