execute unless score #state sf1_rt matches 0 run return fail
$execute if data storage stateful:points points.$(id){registered:1} run function stateful:point/delete_display with storage stateful:points points.$(id)
$data modify storage stateful:points points.$(id).enabled set value 0
$data modify storage stateful:points points.$(id).registered set value 0
$bossbar remove stateful:point/$(id)
$tellraw @s {text:"拠点$(id)を無効化しました。再登録で有効になります。",color:"gray"}
