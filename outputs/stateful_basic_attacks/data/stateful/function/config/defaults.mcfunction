execute unless score #state sf1_rt matches 0 run return fail
data modify storage stateful:config values set value {"tickets":100,"death_penalty":2,"respawn_seconds":8,"time_seconds":300,"countdown_seconds":5,"team_size":3,"test_mode":0,"allow_duplicates":1}
