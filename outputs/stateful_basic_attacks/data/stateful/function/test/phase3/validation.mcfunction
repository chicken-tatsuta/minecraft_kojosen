execute unless data storage stateful:lab {allowed:1b} run return fail
data modify storage stateful:points points.c.registered set value 0
function stateful:game/start
execute if score #state sf1_rt matches 0 run say [SF3_TEST] unregistered_point_blocks_conquest PASS
execute unless score #state sf1_rt matches 0 run say [SF3_TEST] unregistered_point_blocks_conquest FAIL
function stateful:point/mode_tdm
function stateful:game/validate
execute if score #valid sf1_rt matches 1 run say [SF3_TEST] tdm_does_not_require_points PASS
execute unless score #valid sf1_rt matches 1 run say [SF3_TEST] tdm_does_not_require_points FAIL
data modify storage stateful:points points.c.registered set value 1
function stateful:point/mode_conquest
function stateful:game/validate
execute if score #valid sf1_rt matches 1 run say [SF3_TEST] registered_conquest_valid PASS
execute unless score #valid sf1_rt matches 1 run say [SF3_TEST] registered_conquest_valid FAIL
function stateful:point/config/set {key:"capture_one_ticks",value:0}
execute if data storage stateful:points config{capture_one_ticks:200} run say [SF3_TEST] invalid_config_rolled_back PASS
execute unless data storage stateful:points config{capture_one_ticks:200} run say [SF3_TEST] invalid_config_rolled_back FAIL
function stateful:point/options {id:"a",radius100:800,height100:200}
execute if data storage stateful:points points.a{radius:8.0d,height:2.0d} run say [SF3_TEST] per_point_geometry_config PASS
execute unless data storage stateful:points points.a{radius:8.0d,height:2.0d} run say [SF3_TEST] per_point_geometry_config FAIL
function stateful:point/options {id:"a",radius100:600,height100:300}
