scoreboard objectives add sf2_rt dummy
scoreboard objectives add sf2_pid dummy
scoreboard objectives add sf2_role dummy
scoreboard objectives add sf2_locked dummy
scoreboard objectives add sf2_pick trigger
scoreboard objectives add sf2_gen dummy
scoreboard objectives add sf2_items dummy
scoreboard objectives add sf2_casts dummy
scoreboard objectives add sf2_mode dummy
scoreboard objectives add sf2_team dummy
scoreboard players add #next sf2_rt 0
execute unless data storage stateful:champions registry run data modify storage stateful:champions registry set value []
execute unless data storage stateful:config values.allow_duplicates run data modify storage stateful:config values.allow_duplicates set value 0
execute if score #verbose sfba_rt matches 1 run say [STATEFUL] Phase2 champions loaded. /function stateful:champion/status
