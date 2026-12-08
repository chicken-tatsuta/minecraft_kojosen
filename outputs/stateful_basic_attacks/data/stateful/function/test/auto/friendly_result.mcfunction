execute unless data storage stateful:lab {allowed:1b} run return fail
execute store result score #after sf0_hp run data get entity SF0_Blue Health 100
execute if score #after sf0_hp = #before sf0_hp run say [SF0_AUTO] FF melee same-team HP unchanged PASS
execute unless score #after sf0_hp = #before sf0_hp run say [SF0_AUTO] FF melee same-team FAIL
team join sf0_blue SF0_Blue
schedule function stateful:test/auto/enemy 2s replace
