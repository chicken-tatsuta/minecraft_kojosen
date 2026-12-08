execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[type=minecraft:player] run return fail
scoreboard players set #count sf1_rt 0
execute as @a[tag=sf1_enrolled,team=stateful_red] run scoreboard players add #count sf1_rt 1
execute unless entity @s[team=stateful_red] if score #count sf1_rt >= #size sf1_cfg run return fail
execute store success score #joined sf1_rt run function stateful:team/enroll
execute unless entity @s[tag=sf1_enrolled] run return fail
execute unless entity @s[team=stateful_red] run function stateful:champion/common/reset_choice
team join stateful_red @s
scoreboard players set @s sf1_side 1
tellraw @s {"text":"Joined RED","color":"red"}
