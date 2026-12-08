tellraw @s [{text:"Conquest config: ",color:"gold"},{nbt:"config",storage:"stateful:points"}]
tellraw @s [{text:"Points: "},{nbt:"points",storage:"stateful:points"}]
tellraw @s [{text:"Pressure debt RED/BLUE: "},{score:{name:"#red_debt",objective:"sf3_rt"}},{text:" / "},{score:{name:"#blue_debt",objective:"sf3_rt"}}]
