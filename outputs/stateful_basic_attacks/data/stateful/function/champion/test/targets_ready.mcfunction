execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless entity @a[name=S2_Ally] run return run schedule function stateful:champion/test/targets_ready 1s replace
execute unless entity @a[name=S2_Enemy] run return run schedule function stateful:champion/test/targets_ready 1s replace
team join stateful_red S2_Ally
team join stateful_blue S2_Enemy
tag S2_Ally add sf2_target
tag S2_Enemy add sf2_target
gamemode survival @a[tag=sf2_target]
attribute S2_Ally minecraft:max_health base set 40
attribute S2_Enemy minecraft:max_health base set 40
effect give @a[tag=sf2_target] minecraft:instant_health 1 10 true
say [STATEFUL] Targets ready: S2_Ally=red / S2_Enemy=blue.
