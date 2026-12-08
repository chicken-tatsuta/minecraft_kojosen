execute unless data storage stateful:lab {allowed:1b} run return fail
scoreboard players add SF1_Red sf1_dead 1
scoreboard players add SF1_Blue sf1_dead 1
schedule function stateful:test/phase1/suite/draw_result 5t replace
