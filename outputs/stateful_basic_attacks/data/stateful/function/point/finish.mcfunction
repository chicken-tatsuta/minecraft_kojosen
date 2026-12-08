execute if score #enabled sf3_rt matches 1 run tellraw @a[tag=sf1_enrolled] [{text:"最終拠点: ",color:"gold"},{nbt:"hud",storage:"stateful:points",interpret:true}]
function stateful:point/hide
