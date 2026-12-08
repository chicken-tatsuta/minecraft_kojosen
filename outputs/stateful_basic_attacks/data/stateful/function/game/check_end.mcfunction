execute unless score #state sf1_rt matches 3 run return 0
execute if score stateful:RED sf1_tickets >= #initial sf1_cfg if score stateful:BLUE sf1_tickets >= #initial sf1_cfg run return run function stateful:game/finish_draw
execute if score stateful:RED sf1_tickets >= #initial sf1_cfg run return run function stateful:game/finish_red
execute if score stateful:BLUE sf1_tickets >= #initial sf1_cfg run return run function stateful:game/finish_blue
