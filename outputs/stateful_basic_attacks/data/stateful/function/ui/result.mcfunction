execute if score #winner sf1_rt matches 0 run title @s subtitle {"text":"DRAW"}
execute if score @s sf1_side = #winner sf1_rt run title @s subtitle {"text":"VICTORY","color":"gold"}
execute unless score #winner sf1_rt matches -1..0 unless score @s sf1_side = #winner sf1_rt run title @s subtitle {"text":"DEFEAT","color":"gray"}
