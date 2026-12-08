execute unless score @s sf2_role matches 1..4 run scoreboard players set #valid sf1_rt 0
execute unless score @s sf2_role matches 1..4 run tellraw @s {"text":"チャンピオン未選択です。/trigger sf2_pick set 1〜4","color":"red"}
execute if entity @s[tag=sf2_test] run scoreboard players set #valid sf1_rt 0
scoreboard players set #duplicates sf2_rt 0
execute if score @s sf1_side matches 1 if score @s sf2_role matches 1 as @a[tag=sf1_enrolled,scores={sf1_side=1,sf2_role=1}] run scoreboard players add #duplicates sf2_rt 1
execute if score @s sf1_side matches 1 if score @s sf2_role matches 2 as @a[tag=sf1_enrolled,scores={sf1_side=1,sf2_role=2}] run scoreboard players add #duplicates sf2_rt 1
execute if score @s sf1_side matches 1 if score @s sf2_role matches 3 as @a[tag=sf1_enrolled,scores={sf1_side=1,sf2_role=3}] run scoreboard players add #duplicates sf2_rt 1
execute if score @s sf1_side matches 1 if score @s sf2_role matches 4 as @a[tag=sf1_enrolled,scores={sf1_side=1,sf2_role=4}] run scoreboard players add #duplicates sf2_rt 1
execute if score @s sf1_side matches 2 if score @s sf2_role matches 1 as @a[tag=sf1_enrolled,scores={sf1_side=2,sf2_role=1}] run scoreboard players add #duplicates sf2_rt 1
execute if score @s sf1_side matches 2 if score @s sf2_role matches 2 as @a[tag=sf1_enrolled,scores={sf1_side=2,sf2_role=2}] run scoreboard players add #duplicates sf2_rt 1
execute if score @s sf1_side matches 2 if score @s sf2_role matches 3 as @a[tag=sf1_enrolled,scores={sf1_side=2,sf2_role=3}] run scoreboard players add #duplicates sf2_rt 1
execute if score @s sf1_side matches 2 if score @s sf2_role matches 4 as @a[tag=sf1_enrolled,scores={sf1_side=2,sf2_role=4}] run scoreboard players add #duplicates sf2_rt 1
execute unless data storage stateful:config values{allow_duplicates:1} if score #duplicates sf2_rt matches 2.. run scoreboard players set #valid sf1_rt 0
