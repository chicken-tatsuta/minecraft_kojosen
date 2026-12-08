execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
function stateful:test/stats_reset
function stateful:test/kit_clear
execute if entity @s[team=sf0_red] run team leave @s
execute if entity @s[team=sf0_blue] run team leave @s
tag @s remove sf0
tag @s remove sf0_human
title @s actionbar {"text":"Phase0 reset. Timed effects/summons expire naturally."}
effect clear @s minecraft:poison
effect clear @s minecraft:slowness
effect clear @s minecraft:strength
effect clear @s minecraft:absorption
function stateful:test/cleanup
function stateful:test/bots_stop
effect clear @s paladins:divine_protection
effect clear @s paladins:battle_banner
effect clear @s rogues:net_trap
