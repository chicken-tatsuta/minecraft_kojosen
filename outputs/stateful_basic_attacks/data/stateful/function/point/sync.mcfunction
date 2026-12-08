$data modify storage stateful:points points.$(id).owner set value "NEUTRAL"
$execute if score point.$(id) sf3_owner matches 1 run data modify storage stateful:points points.$(id).owner set value "RED"
$execute if score point.$(id) sf3_owner matches 2 run data modify storage stateful:points points.$(id).owner set value "BLUE"
$data modify storage stateful:points points.$(id).state set from storage stateful:points points.$(id).owner
$execute if score point.$(id) sf3_state matches 3 run data modify storage stateful:points points.$(id).state set value "CAPTURING"
$execute if score point.$(id) sf3_state matches 4 run data modify storage stateful:points points.$(id).state set value "CONTESTED"
$data modify storage stateful:points points.$(id).capturing set value "NONE"
$execute if score point.$(id) sf3_prog matches 1.. run data modify storage stateful:points points.$(id).capturing set value "RED"
$execute if score point.$(id) sf3_prog matches ..-1 run data modify storage stateful:points points.$(id).capturing set value "BLUE"
$execute store result storage stateful:points points.$(id).progress int 1 run scoreboard players get point.$(id) sf3_prog
$execute store result storage stateful:points points.$(id).red_count int 1 run scoreboard players get point.$(id) sf3_red
$execute store result storage stateful:points points.$(id).blue_count int 1 run scoreboard players get point.$(id) sf3_blue
$scoreboard players operation point.$(id) sf3_pct = point.$(id) sf3_prog
$execute if score point.$(id) sf3_pct matches ..-1 run scoreboard players operation point.$(id) sf3_pct *= #minus sf3_rt
$scoreboard players operation point.$(id) sf3_pct *= #hundred sf3_rt
$scoreboard players operation point.$(id) sf3_pct /= #scale sf3_rt
$data modify storage stateful:point_tmp visual set from storage stateful:points points.$(id)
data modify storage stateful:point_tmp visual.color set value "white"
data modify storage stateful:point_tmp visual.block set value "minecraft:light_gray_stained_glass"
$execute if score point.$(id) sf3_owner matches 1 run data modify storage stateful:point_tmp visual.color set value "red"
$execute if score point.$(id) sf3_owner matches 1 run data modify storage stateful:point_tmp visual.block set value "minecraft:red_stained_glass"
$execute if score point.$(id) sf3_owner matches 2 run data modify storage stateful:point_tmp visual.color set value "blue"
$execute if score point.$(id) sf3_owner matches 2 run data modify storage stateful:point_tmp visual.block set value "minecraft:blue_stained_glass"
$execute if score point.$(id) sf3_state matches 4 run data modify storage stateful:point_tmp visual.color set value "yellow"
$execute if score point.$(id) sf3_state matches 4 run data modify storage stateful:point_tmp visual.block set value "minecraft:yellow_stained_glass"
$execute store result storage stateful:point_tmp visual.percent int 1 run scoreboard players get point.$(id) sf3_pct
data modify storage stateful:point_tmp visual.caption set value "中立・円に入って占領"
$execute if score point.$(id) sf3_owner matches 1 run data modify storage stateful:point_tmp visual.caption set value "赤チームが確保"
$execute if score point.$(id) sf3_owner matches 2 run data modify storage stateful:point_tmp visual.caption set value "青チームが確保"
$execute if score point.$(id) sf3_state matches 3 if score point.$(id) sf3_prog matches 1.. run data modify storage stateful:point_tmp visual.caption set value "赤チームが占領中"
$execute if score point.$(id) sf3_state matches 3 if score point.$(id) sf3_prog matches ..-1 run data modify storage stateful:point_tmp visual.caption set value "青チームが占領中"
$execute if score point.$(id) sf3_state matches 4 run data modify storage stateful:point_tmp visual.caption set value "競合中・敵を円から追い出そう"
function stateful:point/bar with storage stateful:point_tmp visual
function stateful:point/hud_append with storage stateful:point_tmp visual
execute if score #visual sf3_rt matches 1 run function stateful:point/render with storage stateful:point_tmp visual
