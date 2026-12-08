execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
player S2_R1 spawn at -8 -60 0 facing 0 0 in minecraft:overworld in survival
player S2_R2 spawn at -9 -60 0 facing 0 0 in minecraft:overworld in survival
player S2_B1 spawn at 8 -60 0 facing 180 0 in minecraft:overworld in survival
player S2_B2 spawn at 9 -60 0 facing 180 0 in minecraft:overworld in survival
schedule function stateful:champion/test/auto/select_teams 2s replace
