data modify storage stateful:tmp queue set from storage stateful:game roster
function stateful:game/poll_queue
function stateful:point/tick
function stateful:game/tickets/apply
function stateful:game/check_end
execute unless score #state sf1_rt matches 3 run return 0
execute as @a[tag=sf1_active,scores={sf1_wait=1}] at @s run function stateful:session/wait
execute as @a[tag=sf1_active,scores={sf1_wait=0},gamemode=!adventure] run gamemode adventure @s
execute as @a[tag=sf1_active,scores={sf1_side=1}] unless entity @s[team=stateful_red] run team join stateful_red @s
execute as @a[tag=sf1_active,scores={sf1_side=2}] unless entity @s[team=stateful_blue] run team join stateful_blue @s
scoreboard players remove #remaining sf1_rt 1
scoreboard players operation #mod sf1_rt = #clock sf1_rt
scoreboard players operation #mod sf1_rt %= #twenty sf1_rt
execute if score #mod sf1_rt matches 0 run function stateful:ui/running
execute in minecraft:overworld run function stateful:combat/track
execute in minecraft:the_nether run function stateful:combat/track
execute in minecraft:the_end run function stateful:combat/track
execute if score #remaining sf1_rt matches ..0 run function stateful:game/timeout
