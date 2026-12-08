function stateful:champion/common/can_select
execute unless score #can_select sf2_rt matches 1 run return fail
execute if score @s sf2_role matches 2 run return run function stateful:champion/status
scoreboard players set #duplicate sf2_rt 0
execute unless entity @s[tag=sf2_test] if score @s sf1_side matches 1 if data storage stateful:champions registry[{side:1,role:2,held:1b}] run scoreboard players set #duplicate sf2_rt 1
execute unless entity @s[tag=sf2_test] if score @s sf1_side matches 2 if data storage stateful:champions registry[{side:2,role:2,held:1b}] run scoreboard players set #duplicate sf2_rt 1
execute unless data storage stateful:config values{allow_duplicates:1} if score #duplicate sf2_rt matches 1 run tellraw @s {"text":"同じチームで選択済みのチャンピオンです。","color":"red"}
execute unless data storage stateful:config values{allow_duplicates:1} if score #duplicate sf2_rt matches 1 run return fail
function stateful:champion/clear
scoreboard players set @s sf2_role 2
function stateful:champion/common/register
execute if entity @s[tag=sf2_test] run function stateful:champion/test/apply
function stateful:champion/status
