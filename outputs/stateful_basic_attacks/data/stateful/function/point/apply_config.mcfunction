scoreboard players set #valid sf3_rt 1
execute store result score #enabled sf3_rt run data get storage stateful:points config.enabled
execute store result score #one sf3_rt run data get storage stateful:points config.capture_one_ticks
execute store result score #two sf3_rt run data get storage stateful:points config.capture_two_ticks
execute store result score #three sf3_rt run data get storage stateful:points config.capture_three_ticks
execute store result score #bonus sf3_rt run data get storage stateful:points config.number_bonus
execute store result score #amount sf3_rt run data get storage stateful:points config.bleed_amount
execute unless score #enabled sf3_rt matches 0..1 run scoreboard players set #valid sf3_rt 0
execute unless score #one sf3_rt matches 5..12000 run scoreboard players set #valid sf3_rt 0
execute unless score #two sf3_rt matches 5..12000 run scoreboard players set #valid sf3_rt 0
execute unless score #three sf3_rt matches 5..12000 run scoreboard players set #valid sf3_rt 0
execute unless score #amount sf3_rt matches 1..100 run scoreboard players set #valid sf3_rt 0
execute unless score #bonus sf3_rt matches 0..1 run scoreboard players set #valid sf3_rt 0
execute store result score #interval sf3_rt run data get storage stateful:points config.bleed_interval_ticks
execute unless score #interval sf3_rt matches 5..12000 run scoreboard players set #valid sf3_rt 0
scoreboard players set #five sf3_rt 5
scoreboard players operation #mod sf3_rt = #interval sf3_rt
scoreboard players operation #mod sf3_rt %= #five sf3_rt
execute unless score #mod sf3_rt matches 0 run scoreboard players set #valid sf3_rt 0
execute unless score #valid sf3_rt matches 1 run return fail
scoreboard players set #rate1 sf3_rt 70000
scoreboard players operation #rate1 sf3_rt /= #one sf3_rt
scoreboard players set #rate2 sf3_rt 70000
scoreboard players operation #rate2 sf3_rt /= #two sf3_rt
scoreboard players set #rate3 sf3_rt 70000
scoreboard players operation #rate3 sf3_rt /= #three sf3_rt
execute if score #bonus sf3_rt matches 0 run scoreboard players operation #rate2 sf3_rt = #rate1 sf3_rt
execute if score #bonus sf3_rt matches 0 run scoreboard players operation #rate3 sf3_rt = #rate1 sf3_rt
scoreboard players set #five sf3_rt 5
