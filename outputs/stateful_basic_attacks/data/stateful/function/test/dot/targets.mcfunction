execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[tag=sf2_test] run return fail
execute at @s positioned ^ ^ ^5 run summon minecraft:husk ~ ~ ~ {Tags:["sf_dot_dummy"],NoAI:1b,PersistenceRequired:1b,Silent:1b,CustomName:{text:"DOT試験対象"}}
tellraw @s {"text":"検証用ハスクを召喚。test/dot/burn または poison、clear、cleanupで操作。","color":"yellow"}
