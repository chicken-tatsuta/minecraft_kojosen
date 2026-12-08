execute unless data storage stateful:lab {allowed:1b} run return fail
execute store result score #before sf0_hp run data get entity SF0_Blue Health 100
player SF0_Red attack once
schedule function stateful:test/auto/friendly_result 5t replace
