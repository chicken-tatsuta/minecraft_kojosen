scoreboard players operation #seconds sf1_rt = #cd sf1_rt
scoreboard players add #seconds sf1_rt 19
scoreboard players operation #seconds sf1_rt /= #twenty sf1_rt
title @a title [{"text":"START IN "},{"score":{"name":"#seconds","objective":"sf1_rt"}}]
