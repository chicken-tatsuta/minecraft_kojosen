execute unless data storage stateful:lab {allowed:1b} run return fail
scoreboard objectives add sf0_hp dummy
scoreboard objectives add sf0_cast dummy
say [STATEFUL Phase0] Loaded. /function stateful:test/help
scoreboard objectives add sf0_max dummy
schedule function stateful:test/auto_melee 8s replace
schedule function stateful:test/bots 2s replace
