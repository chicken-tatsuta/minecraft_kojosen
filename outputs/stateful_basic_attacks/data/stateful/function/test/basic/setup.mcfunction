execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
scoreboard objectives add sfba_test dummy
scoreboard players set #test sfba_rt 1
gamerule minecraft:natural_health_regeneration false
execute as SF3_R1 run function stateful:champion/test/enter
execute as SF3_R1 run function stateful:champion/select/assassin
gamemode adventure @a[tag=sf3_bot]
tp @a[tag=sf3_bot] 0.0 -60.0 24.0
tp SF3_R1 0.0 -60.0 0.0 0 0
tp SF3_B1 0.0 -60.0 2.0
tp SF3_B2 1.0 -60.0 2.0
tp SF3_R2 -1.0 -60.0 2.0
execute as @a[tag=sf3_bot,tag=!sf2_test] run attribute @s minecraft:max_health base set 100
execute as @a[tag=sf3_bot,tag=!sf2_test] run attribute @s minecraft:armor base set 0
execute as @a[tag=sf3_bot,tag=!sf2_test] run attribute @s minecraft:knockback_resistance base set 1
effect clear @a[tag=sf3_bot] minecraft:instant_health
effect give @a[tag=sf3_bot] minecraft:instant_health 1 10 true
say [SFBA_READY] laboratory ready
