execute unless score #state sf1_rt matches 0 run return fail
execute if data storage stateful:config {score_race_revision:1} run return 0
data modify storage stateful:config values.tickets set value 100
data modify storage stateful:config values.time_seconds set value 300
data modify storage stateful:config values.death_penalty set value 2
data modify storage stateful:config score_race_revision set value 1
function stateful:config/apply
say [STATEFUL] Score race: first to 100, five minutes, death gives opponents 2.
