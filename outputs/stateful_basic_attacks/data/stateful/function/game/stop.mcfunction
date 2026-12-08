execute unless score #state sf1_rt matches 2..3 run return fail
scoreboard players set #winner sf1_rt -1
function stateful:game/finish
