execute unless score #state sf1_rt matches 0 run return fail
function stateful:config/two_points
function stateful:config/score_race
function stateful:config/apply
function stateful:game/validate
execute unless score #valid sf1_rt matches 1 run tellraw @a {"text":"START ABORTED: set all four spawn points, valid team sizes, and empty participant inventories.","color":"red"}
execute unless score #valid sf1_rt matches 1 run return fail
scoreboard players set #state sf1_rt 1
data modify storage stateful:game roster set value []
execute as @a[tag=sf1_enrolled] run function stateful:session/capture
execute unless score #valid sf1_rt matches 1 run scoreboard players set #state sf1_rt 0
execute unless score #valid sf1_rt matches 1 run return fail
scoreboard players add #epoch sf1_rt 1
execute unless score #rules_saved sf1_rt matches 1 run function stateful:game/save_rules
scoreboard players set #rules_saved sf1_rt 1
gamerule minecraft:immediate_respawn true
gamerule minecraft:keep_inventory true
gamerule minecraft:pvp true
team modify stateful_red friendlyFire false
team modify stateful_blue friendlyFire false
scoreboard players set stateful:RED sf1_tickets 0
scoreboard players set stateful:BLUE sf1_tickets 0
scoreboard players operation #remaining sf1_rt = #duration sf1_cfg
scoreboard players operation #remaining sf1_rt *= #twenty sf1_rt
scoreboard players operation #cd sf1_rt = #countdown sf1_cfg
scoreboard players operation #cd sf1_rt *= #twenty sf1_rt
scoreboard players set #red_delta sf1_rt 0
scoreboard players set #blue_delta sf1_rt 0
scoreboard players set #winner sf1_rt -1
execute as @a[tag=sf1_enrolled] at @s run function stateful:session/prepare
scoreboard objectives setdisplay sidebar sf1_tickets
bossbar set stateful:clock visible true
scoreboard players set #state sf1_rt 2
function stateful:ui/countdown
function stateful:game/status
