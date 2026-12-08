execute unless entity @s[gamemode=spectator] run gamemode spectator @s
scoreboard players operation #wait_seconds sf1_rt = @s sf1_due
scoreboard players operation #wait_seconds sf1_rt -= #clock sf1_rt
scoreboard players add #wait_seconds sf1_rt 19
scoreboard players operation #wait_seconds sf1_rt /= #twenty sf1_rt
title @s actionbar [{"text":"RESPAWN "},{"score":{"name":"#wait_seconds","objective":"sf1_rt"}},{"text":"s"}]
execute if score #clock sf1_rt >= @s sf1_due unless entity @s[nbt={Health:0.0f}] run function stateful:session/spawn
