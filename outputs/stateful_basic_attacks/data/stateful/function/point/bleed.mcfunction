# Weighted pressure accrues every 5 ticks; settle only at global interval boundaries.
scoreboard players operation #add sf3_rt = #blue_owned sf3_rt
scoreboard players operation #add sf3_rt *= #five sf3_rt
scoreboard players operation #red_debt sf3_rt += #add sf3_rt
scoreboard players operation #add sf3_rt = #red_owned sf3_rt
scoreboard players operation #add sf3_rt *= #five sf3_rt
scoreboard players operation #blue_debt sf3_rt += #add sf3_rt
scoreboard players add #pressure_clock sf3_rt 5
execute if score #pressure_clock sf3_rt >= #interval sf3_rt run function stateful:point/settle
