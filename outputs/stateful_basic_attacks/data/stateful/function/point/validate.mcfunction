function stateful:point/apply_config
execute unless score #valid sf3_rt matches 1 run scoreboard players set #valid sf1_rt 0
execute unless score #valid sf3_rt matches 1 run tellraw @a {text:"[Conquest] 設定値が不正です。point/statusで確認してください。",color:"red"}
execute unless score #enabled sf3_rt matches 1 run return 0
scoreboard players set #registered sf3_rt 0
data modify storage stateful:point_tmp queue set from storage stateful:points ids
function stateful:point/validate_queue
execute if score #registered sf3_rt matches 0 run scoreboard players set #valid sf1_rt 0
execute if score #valid sf1_rt matches 0 run tellraw @a {text:"[Conquest] 有効な全拠点の登録・設定が必要です。point/helpを参照。",color:"red"}
