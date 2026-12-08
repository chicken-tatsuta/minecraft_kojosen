execute unless score #state sf1_rt matches 0 run return fail
data modify storage stateful:config values.test_mode set value 1
function stateful:config/apply
