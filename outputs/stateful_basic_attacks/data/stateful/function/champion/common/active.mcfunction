execute if score #state sf1_rt matches 3 unless score @s sf2_role = @s sf2_locked run scoreboard players operation @s sf2_role = @s sf2_locked
execute unless entity @s[tag=sf2_applied] run function stateful:champion/loadout
function stateful:champion/common/reconcile
