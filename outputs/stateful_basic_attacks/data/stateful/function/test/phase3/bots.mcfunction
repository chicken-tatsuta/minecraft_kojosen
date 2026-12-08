execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
player SF3_R1 spawn at -16 -60 2 facing 0 0 in minecraft:overworld in survival
player SF3_R2 spawn at -16 -60 4 facing 0 0 in minecraft:overworld in survival
player SF3_R3 spawn at -16 -60 6 facing 0 0 in minecraft:overworld in survival
player SF3_B1 spawn at 64 -60 2 facing 0 0 in minecraft:overworld in survival
player SF3_B2 spawn at 64 -60 4 facing 0 0 in minecraft:overworld in survival
player SF3_B3 spawn at 64 -60 6 facing 0 0 in minecraft:overworld in survival
schedule function stateful:test/phase3/ready 1s replace
