scoreboard objectives add sf3_rt dummy
scoreboard objectives add sf3_owner dummy
scoreboard objectives add sf3_prog dummy
scoreboard objectives add sf3_state dummy
scoreboard objectives add sf3_red dummy
scoreboard objectives add sf3_blue dummy
scoreboard objectives add sf3_pct dummy
execute unless data storage stateful:points config run function stateful:point/defaults
scoreboard players set #scale sf3_rt 14000
scoreboard players set #hundred sf3_rt 100
execute unless score #state sf1_rt matches 2..3 run function stateful:point/hide
scoreboard players set #minus sf3_rt -1
scoreboard players set #scan_only sf3_rt 0
function stateful:config/two_points
function stateful:config/score_race
