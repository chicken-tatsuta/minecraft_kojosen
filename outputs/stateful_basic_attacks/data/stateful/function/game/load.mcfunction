scoreboard objectives add sf1_rt dummy
scoreboard objectives add sf1_cfg dummy
scoreboard objectives add sf1_tickets dummy
scoreboard objectives add sf1_dead deathCount
scoreboard objectives add sf1_seen dummy
scoreboard objectives add sf1_wait dummy
scoreboard objectives add sf1_due dummy
scoreboard objectives add sf1_epoch dummy
scoreboard objectives add sf1_side dummy
scoreboard objectives add sf1_mode dummy
scoreboard objectives add sf1_owned dummy
execute unless score #state sf1_rt matches 0..5 run scoreboard players set #state sf1_rt 0
scoreboard players add #epoch sf1_rt 0
scoreboard players add #clock sf1_rt 0
execute unless data storage stateful:config values run function stateful:config/defaults
execute if score #state sf1_rt matches 0 run function stateful:config/apply
bossbar add stateful:clock {"text":"STATEFUL"}
execute unless score #state sf1_rt matches 1..3 run bossbar set stateful:clock visible false
execute if score #state sf1_rt matches 1..3 run bossbar set stateful:clock visible true
team add stateful_red
team add stateful_blue
team modify stateful_red color red
team modify stateful_blue color blue
team modify stateful_red friendlyFire false
team modify stateful_blue friendlyFire false
team modify stateful_red seeFriendlyInvisibles false
team modify stateful_blue seeFriendlyInvisibles false
execute if score #verbose sfba_rt matches 1 run say [STATEFUL] Phase1 loaded. /function stateful:admin/help
scoreboard objectives add sf0_hp dummy
scoreboard objectives add sf0_cast dummy
scoreboard objectives add sf0_max dummy
function stateful:game/migrate_tickets
function stateful:champion/common/load
function stateful:point/load
scoreboard objectives add sfba_rt dummy
scoreboard players set #enabled sfba_rt 1
scoreboard players add #test sfba_rt 0
scoreboard players set #guard_loaded sfba_rt 0
scoreboard objectives modify sf1_tickets displayname {"text":"STATEFUL Score"}
function stateful:champion/test/targets_stop

function stateful:flow/load
function stateful:config/free_roles
