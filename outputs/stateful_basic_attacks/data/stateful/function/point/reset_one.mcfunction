$scoreboard players set point.$(id) sf3_owner 0
$scoreboard players set point.$(id) sf3_prog 0
$scoreboard players set point.$(id) sf3_state 0
$scoreboard players set point.$(id) sf3_red 0
$scoreboard players set point.$(id) sf3_blue 0
$scoreboard players set point.$(id) sf3_pct 0
$data modify storage stateful:points points.$(id).owner set value "NEUTRAL"
$data modify storage stateful:points points.$(id).state set value "NEUTRAL"
$data modify storage stateful:points points.$(id).progress set value 0
$data modify storage stateful:points points.$(id).capturing set value "NONE"
$data modify storage stateful:points points.$(id).red_count set value 0
$data modify storage stateful:points points.$(id).blue_count set value 0
$bossbar add stateful:point/$(id) {text:"$(id)"}
$bossbar set stateful:point/$(id) max 100
$bossbar set stateful:point/$(id) visible false
