execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
team add sf0_red
team add sf0_blue
team modify sf0_red color red
team modify sf0_blue color blue
team modify sf0_red friendlyFire false
team modify sf0_blue friendlyFire false
team modify sf0_red seeFriendlyInvisibles false
team modify sf0_blue seeFriendlyInvisibles false
gamerule minecraft:pvp true
gamerule minecraft:spawn_mobs false
gamerule minecraft:fire_spread_radius_around_player 0
time set day
weather clear
function stateful:test/help
