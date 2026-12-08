scoreboard players operation #loss sf3_rt = #blue_debt sf3_rt
scoreboard players operation #loss sf3_rt /= #interval sf3_rt
scoreboard players operation #blue_debt sf3_rt %= #interval sf3_rt
scoreboard players operation #loss sf3_rt *= #amount sf3_rt
scoreboard players operation #red_delta sf1_rt += #loss sf3_rt
