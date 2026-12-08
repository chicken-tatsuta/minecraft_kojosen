execute unless score #state sf1_rt matches 0 run return fail
data modify storage stateful:points config.enabled set value 1
tellraw @a {text:"次の試合モード: CONQUEST",color:"gold"}
