execute unless score #state sf1_rt matches 2..3 run return fail
scoreboard players set #state sf1_rt 4
function stateful:point/finish
function stateful:combat/cleanup_loaded
execute as @a[tag=sf1_active] run function stateful:session/finish
bossbar set stateful:clock visible false
execute if score #winner sf1_rt matches 0 run title @a title {"text":"DRAW","color":"yellow"}
execute if score #winner sf1_rt matches 1 run title @a title {"text":"RED WINS","color":"red"}
execute if score #winner sf1_rt matches 2 run title @a title {"text":"BLUE WINS","color":"blue"}
execute if score #winner sf1_rt matches -1 run title @a title {"text":"MATCH STOPPED","color":"gray"}
execute as @a[tag=sf1_enrolled] run function stateful:ui/result
execute if score #verbose sfba_rt matches 1 run say [STATEFUL_EVENT] FINISHED
function stateful:game/status
