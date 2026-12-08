execute unless score @s sf2_role matches 1..4 run return fail
function stateful:champion/common/identify
function stateful:champion/common/capture with storage stateful:tmp who
execute if score @s sf2_role matches 1 run function stateful:champion/assassin/attributes
execute if score @s sf2_role matches 2 run function stateful:champion/mage/attributes
execute if score @s sf2_role matches 3 run function stateful:champion/tank/attributes
execute if score @s sf2_role matches 4 run function stateful:champion/support/attributes
tag @s add sf2_applied
function stateful:champion/common/resupply
