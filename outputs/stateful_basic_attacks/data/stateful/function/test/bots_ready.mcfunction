execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
team join sf0_red SF0_Red
team join sf0_blue SF0_Blue
tag SF0_Red add sf0
tag SF0_Blue add sf0
attribute SF0_Red minecraft:max_health base set 80
attribute SF0_Blue minecraft:max_health base set 80
effect give @a[name=SF0_Red] minecraft:instant_health 1 10 true
effect give @a[name=SF0_Blue] minecraft:instant_health 1 10 true
say [SF0] Red bot x=-3 / Blue bot x=3 / z=8. Observe: /function stateful:test/inspect
