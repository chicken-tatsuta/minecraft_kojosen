execute unless data storage stateful:lab {allowed:1b} run return fail
execute store result score #after sf0_hp run data get entity SF0_Blue Health 100
execute if score #after sf0_hp < #before sf0_hp run say [SF0_AUTO] melee enemy HP reduced PASS
execute unless score #after sf0_hp < #before sf0_hp run say [SF0_AUTO] melee enemy UNCONFIRMED (miss or disabled)
tp SF0_Red -3 -60 8 180 0
tp SF0_Blue 3 -60 8 180 0
function stateful:test/bots_ready
