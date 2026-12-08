execute unless score #state sf1_rt matches 0 run return fail
$execute unless data storage stateful:config values.$(key) run return fail
$data modify storage stateful:config values.$(key) set value $(value)
function stateful:config/apply
