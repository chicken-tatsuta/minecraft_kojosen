execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 3 run return fail
damage @a[name=SF1_Red,limit=1] 1000 minecraft:out_of_world
schedule function stateful:test/phase1/timing_rejoin 1s replace
schedule function stateful:test/phase1/timing_early 145t replace
schedule function stateful:test/phase1/timing_late 170t replace
