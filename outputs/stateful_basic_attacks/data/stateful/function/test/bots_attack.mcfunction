execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
player SF0_Red attack interval 20
player SF0_Blue attack interval 20
