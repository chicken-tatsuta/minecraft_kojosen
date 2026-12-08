$scoreboard players operation #delta sf1_rt = $(name) sf1_dead
$scoreboard players operation #delta sf1_rt -= $(name) sf1_seen
$scoreboard players operation $(name) sf1_seen = $(name) sf1_dead
scoreboard players operation #delta sf1_rt *= #penalty sf1_cfg
$execute if score $(name) sf1_side matches 1 run scoreboard players operation #blue_delta sf1_rt += #delta sf1_rt
$execute if score $(name) sf1_side matches 2 run scoreboard players operation #red_delta sf1_rt += #delta sf1_rt
$scoreboard players set $(name) sf1_wait 1
$scoreboard players operation $(name) sf1_due = #clock sf1_rt
$scoreboard players operation $(name) sf1_due += #respawn_ticks sf1_rt
$execute as @a[name=$(name)] at @s run function stateful:session/dead
$execute if score #verbose sfba_rt matches 1 run say [STATEFUL_EVENT] DEATH $(name)
