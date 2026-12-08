execute if score #state sf1_rt matches 0 run scoreboard players enable @a sf2_pick
execute as @a[scores={sf2_pick=1..}] run function stateful:champion/common/trigger
execute if score #state sf1_rt matches 3 as @a[tag=sf1_active,scores={sf1_wait=0}] run function stateful:champion/common/active
execute if score #state sf1_rt matches 0 as @a[tag=sf2_test,scores={sf2_role=1..4}] run function stateful:champion/common/active
execute in minecraft:overworld run function stateful:champion/common/remove_drops
execute in minecraft:the_nether run function stateful:champion/common/remove_drops
execute in minecraft:the_end run function stateful:champion/common/remove_drops
