execute unless score #state sf1_rt matches 0 run return fail
$execute if data storage stateful:points points.$(id) run return fail
execute store result score #length sf3_rt run data get storage stateful:points ids
execute if score #length sf3_rt matches 8.. run return fail
$data modify storage stateful:points points.$(id) set value {id:"$(id)",name:"$(name)",enabled:1,registered:0,radius:6.0,height:3.0}
$data modify storage stateful:points ids append value {id:"$(id)"}
$function stateful:point/register {id:"$(id)"}
