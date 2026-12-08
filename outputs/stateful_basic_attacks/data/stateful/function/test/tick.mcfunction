execute unless data storage stateful:lab {allowed:1b} run return fail
execute as @a[tag=sf0] store result score @s sf0_hp run data get entity @s Health 1
execute as @a[tag=sf0_human] run function stateful:test/hp
execute as @a[tag=sf0_human] store result score @s sf0_max run attribute @s minecraft:max_health get
execute as @a[tag=!sf0_booted,name=!SF0_Red,name=!SF0_Blue] at @s run function stateful:test/bootstrap
