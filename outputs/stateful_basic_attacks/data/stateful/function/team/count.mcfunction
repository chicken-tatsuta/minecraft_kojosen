scoreboard players set #red_count sf1_rt 0
scoreboard players set #blue_count sf1_rt 0
execute as @a[tag=sf1_enrolled,team=stateful_red] run scoreboard players add #red_count sf1_rt 1
execute as @a[tag=sf1_enrolled,team=stateful_blue] run scoreboard players add #blue_count sf1_rt 1
