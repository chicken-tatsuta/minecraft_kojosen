execute unless score #state sf1_rt matches 0 run return fail
$execute unless data storage stateful:points config.$(key) run return fail
data modify storage stateful:point_tmp old_config set from storage stateful:points config
$data modify storage stateful:points config.$(key) set value $(value)
function stateful:point/apply_config
execute unless score #valid sf3_rt matches 1 run data modify storage stateful:points config set from storage stateful:point_tmp old_config
execute unless score #valid sf3_rt matches 1 run tellraw @s {text:"設定値が範囲外のため元に戻しました。",color:"red"}
function stateful:point/apply_config
