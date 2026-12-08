scoreboard players operation #seconds sf1_rt = #remaining sf1_rt
scoreboard players add #seconds sf1_rt 19
scoreboard players operation #seconds sf1_rt /= #twenty sf1_rt
bossbar set stateful:clock players @a
execute store result bossbar stateful:clock max run scoreboard players get #duration sf1_cfg
execute store result bossbar stateful:clock value run scoreboard players get #seconds sf1_rt
bossbar set stateful:clock name [{"text":"STATEFUL | "},{"score":{"name":"#seconds","objective":"sf1_rt"}},{"text":"s remaining"}]
execute if score #enabled sf3_rt matches 1 run bossbar set stateful:clock name [{text:"STATEFUL | "},{score:{name:"#seconds",objective:"sf1_rt"}},{text:"s | "},{nbt:"hud",storage:"stateful:points",interpret:true}]
