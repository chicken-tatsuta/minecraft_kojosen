execute unless score #state sf1_rt matches 3 run return fail
execute if score stateful:RED sf1_tickets > stateful:BLUE sf1_tickets run return run function stateful:game/finish_red
execute if score stateful:BLUE sf1_tickets > stateful:RED sf1_tickets run return run function stateful:game/finish_blue
function stateful:game/finish_draw
