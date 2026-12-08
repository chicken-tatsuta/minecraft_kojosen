execute unless score #state sf1_rt matches 0 run return fail
execute if data storage stateful:config {free_roles_revision:1} run return 0
data modify storage stateful:config values.allow_duplicates set value 1
data modify storage stateful:config free_roles_revision set value 1
