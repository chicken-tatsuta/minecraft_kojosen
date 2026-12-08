scoreboard players operation #ai_check sfba_rt = #clock sf1_rt
scoreboard players set #ai_twenty sfba_rt 20
scoreboard players operation #ai_check sfba_rt %= #ai_twenty sfba_rt
execute if score #ai_check sfba_rt matches 0 run function stateful:champion/test/targets_stop
