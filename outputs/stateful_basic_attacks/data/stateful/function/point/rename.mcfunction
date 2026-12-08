execute unless score #state sf1_rt matches 0 run return fail
$execute unless data storage stateful:points points.$(id) run return fail
$data modify storage stateful:points points.$(id).name set value "$(name)"
