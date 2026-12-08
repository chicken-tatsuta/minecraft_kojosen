execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
kill @e[type=paladins:battle_banner]
kill @e[type=wizards:frost_elemental]
