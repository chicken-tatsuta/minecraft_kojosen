execute unless data storage stateful:lab {allowed:1b} run return fail
scoreboard players add @s sf0_cast 1
say [SF0_CAST] strength
advancement revoke @s only stateful:test/strength
