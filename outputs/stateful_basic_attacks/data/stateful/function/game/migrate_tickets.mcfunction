execute unless score stateful:RED sf1_tickets = stateful:RED sf1_tickets if score #RED sf1_tickets = #RED sf1_tickets run scoreboard players operation stateful:RED sf1_tickets = #RED sf1_tickets
execute unless score stateful:BLUE sf1_tickets = stateful:BLUE sf1_tickets if score #BLUE sf1_tickets = #BLUE sf1_tickets run scoreboard players operation stateful:BLUE sf1_tickets = #BLUE sf1_tickets
scoreboard players add stateful:RED sf1_tickets 0
scoreboard players add stateful:BLUE sf1_tickets 0
scoreboard players display name stateful:RED sf1_tickets {text:"RED",color:"red"}
scoreboard players display name stateful:BLUE sf1_tickets {text:"BLUE",color:"blue"}
team join stateful_red stateful:RED
team join stateful_blue stateful:BLUE
scoreboard players reset #RED sf1_tickets
scoreboard players reset #BLUE sf1_tickets
execute if score #state sf1_rt matches 1..4 run scoreboard objectives setdisplay sidebar sf1_tickets
