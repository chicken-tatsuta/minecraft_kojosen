function stateful:champion/common/identify
function stateful:champion/common/unregister with storage stateful:tmp who
data modify storage stateful:tmp entry set value {held:1b}
execute store result storage stateful:tmp entry.pid int 1 run scoreboard players get @s sf2_pid
execute store result storage stateful:tmp entry.side int 1 run scoreboard players get @s sf1_side
execute store result storage stateful:tmp entry.role int 1 run scoreboard players get @s sf2_role
data modify storage stateful:tmp entry.uuid set from entity @s UUID
execute if entity @s[tag=sf2_test] run data modify storage stateful:tmp entry.held set value 0b
data modify storage stateful:champions registry append from storage stateful:tmp entry
