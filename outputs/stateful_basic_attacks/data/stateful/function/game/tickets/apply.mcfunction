scoreboard players operation stateful:RED sf1_tickets += #red_delta sf1_rt
scoreboard players operation stateful:BLUE sf1_tickets += #blue_delta sf1_rt
scoreboard players set #red_delta sf1_rt 0
scoreboard players set #blue_delta sf1_rt 0
execute if score stateful:RED sf1_tickets matches ..-1 run scoreboard players set stateful:RED sf1_tickets 0
execute if score stateful:BLUE sf1_tickets matches ..-1 run scoreboard players set stateful:BLUE sf1_tickets 0
execute if score stateful:RED sf1_tickets > #initial sf1_cfg run scoreboard players operation stateful:RED sf1_tickets = #initial sf1_cfg
execute if score stateful:BLUE sf1_tickets > #initial sf1_cfg run scoreboard players operation stateful:BLUE sf1_tickets = #initial sf1_cfg
