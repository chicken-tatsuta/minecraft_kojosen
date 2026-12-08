execute unless score #state sf1_rt matches 0 run return fail
execute store result score #initial sf1_cfg run data get storage stateful:config values.tickets
execute store result score #penalty sf1_cfg run data get storage stateful:config values.death_penalty
execute store result score #respawn sf1_cfg run data get storage stateful:config values.respawn_seconds
execute store result score #duration sf1_cfg run data get storage stateful:config values.time_seconds
execute store result score #countdown sf1_cfg run data get storage stateful:config values.countdown_seconds
execute store result score #size sf1_cfg run data get storage stateful:config values.team_size
execute store result score #test sf1_cfg run data get storage stateful:config values.test_mode
execute if score #initial sf1_cfg matches ..0 run scoreboard players set #initial sf1_cfg 1
execute if score #penalty sf1_cfg matches ..0 run scoreboard players set #penalty sf1_cfg 1
execute if score #respawn sf1_cfg matches ..0 run scoreboard players set #respawn sf1_cfg 1
execute if score #duration sf1_cfg matches ..0 run scoreboard players set #duration sf1_cfg 1
execute if score #countdown sf1_cfg matches ..0 run scoreboard players set #countdown sf1_cfg 1
execute if score #size sf1_cfg matches ..0 run scoreboard players set #size sf1_cfg 1
scoreboard players set #twenty sf1_rt 20
scoreboard players operation #respawn_ticks sf1_rt = #respawn sf1_cfg
scoreboard players operation #respawn_ticks sf1_rt *= #twenty sf1_rt
