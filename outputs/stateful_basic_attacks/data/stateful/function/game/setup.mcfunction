execute unless score #state sf1_rt matches 0 run return fail
function stateful:config/apply
team modify stateful_red friendlyFire false
team modify stateful_blue friendlyFire false
scoreboard objectives modify sf1_tickets displayname {"text":"STATEFUL Score"}
team join stateful_red stateful:RED
team join stateful_blue stateful:BLUE
function stateful:game/status
scoreboard players display name stateful:RED sf1_tickets {text:"RED",color:"red"}
scoreboard players display name stateful:BLUE sf1_tickets {text:"BLUE",color:"blue"}
