execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[type=minecraft:player] run return fail
scoreboard players set #count sf1_rt 0
execute as @a[tag=sf1_enrolled,team=stateful_blue] run scoreboard players add #count sf1_rt 1
execute unless entity @s[team=stateful_blue] if score #count sf1_rt >= #size sf1_cfg run return fail
execute store success score #joined sf1_rt run function stateful:team/enroll
execute unless entity @s[tag=sf1_enrolled] run return fail
execute unless entity @s[team=stateful_blue] run function stateful:champion/common/reset_choice
team join stateful_blue @s
scoreboard players set @s sf1_side 2
tellraw @s {"text":"Joined BLUE","color":"blue"}
