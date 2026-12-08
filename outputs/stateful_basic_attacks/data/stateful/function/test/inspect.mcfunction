execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
data get entity SF0_Red Health
data get entity SF0_Red active_effects
data get entity SF0_Red Fire
data get entity SF0_Red Pos
data get entity SF0_Blue Health
data get entity SF0_Blue active_effects
data get entity SF0_Blue Fire
data get entity SF0_Blue Pos
