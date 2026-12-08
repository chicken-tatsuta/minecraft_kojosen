stateful_dot clear @s
clear @s *[minecraft:custom_data~{stateful_match:1b}]
function stateful:champion/common/identify
function stateful:champion/common/restore with storage stateful:tmp who
tag @s remove sf2_applied
attribute @s minecraft:max_health modifier remove stateful:match
attribute @s minecraft:movement_speed modifier remove stateful:match
attribute @s minecraft:armor modifier remove stateful:match
