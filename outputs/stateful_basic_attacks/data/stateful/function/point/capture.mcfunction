$scoreboard players set #owner sf3_rt $(owner)
scoreboard players set #progress sf3_rt 0
$data modify storage stateful:point_tmp announcement set from storage stateful:points points.$(id)
execute if score #owner sf3_rt matches 1 run tellraw @a[tag=sf1_enrolled] [{text:"拠点 ",color:"gold"},{nbt:"announcement.name",storage:"stateful:point_tmp"},{text:" をREDが占領！",color:"red"}]
execute if score #owner sf3_rt matches 2 run tellraw @a[tag=sf1_enrolled] [{text:"拠点 ",color:"gold"},{nbt:"announcement.name",storage:"stateful:point_tmp"},{text:" をBLUEが占領！",color:"blue"}]
