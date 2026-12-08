# One-time idle-only migration. Preserve existing coordinates and other tuning.
execute unless score #state sf1_rt matches 0 run return fail
execute if data storage stateful:config {two_points_revision:1} run return 0
data modify storage stateful:config values.tickets set value 100
data modify storage stateful:config values.death_penalty set value 2
data modify storage stateful:points ids set value [{id:"a"},{id:"b"}]
data modify storage stateful:points config.bleed_interval_ticks set value 100
data modify storage stateful:points config.bleed_amount set value 1
execute if data storage stateful:points points.c{registered:1} run function stateful:point/delete_display with storage stateful:points points.c
bossbar set stateful:point/c visible false
bossbar set stateful:point/c players
data modify storage stateful:points points.c.enabled set value 0
data modify storage stateful:points hud set value []
data modify storage stateful:config two_points_revision set value 1
function stateful:config/apply
say [STATEFUL] Two points A/B; tickets 100; death -2; pressure 1/point/5s.
