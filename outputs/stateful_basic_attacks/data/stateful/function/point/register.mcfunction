execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[type=minecraft:player] run return fail
$execute unless data storage stateful:points points.$(id) run return fail
$execute if data storage stateful:points points.$(id){registered:1} run function stateful:point/delete_display with storage stateful:points points.$(id)
$data modify storage stateful:points points.$(id).x set from entity @s Pos[0]
$data modify storage stateful:points points.$(id).y set from entity @s Pos[1]
$data modify storage stateful:points points.$(id).z set from entity @s Pos[2]
$data modify storage stateful:points points.$(id).dim set from entity @s Dimension
$data modify storage stateful:points points.$(id).registered set value 1
$data modify storage stateful:points points.$(id).enabled set value 1
data modify storage stateful:point_tmp dim set value {}
data modify storage stateful:point_tmp dim.dim set from entity @s Dimension
function stateful:point/remember_dimension with storage stateful:point_tmp dim
$function stateful:point/reset_one {id:"$(id)"}
$tellraw @s {text:"拠点$(id)を現在位置に登録しました。point/debugで範囲を確認。",color:"green"}
