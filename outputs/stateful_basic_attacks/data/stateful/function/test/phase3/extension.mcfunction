execute unless data storage stateful:lab {allowed:1b} run return fail
tp SF3_R1 72.0 -60.0 0.0
execute as SF3_R1 run function stateful:point/add {id:"d",name:"D"}
execute if data storage stateful:points points.d{registered:1,enabled:1} run say [SF3_TEST] extra_point_registered PASS
execute unless data storage stateful:points points.d{registered:1,enabled:1} run say [SF3_TEST] extra_point_registered FAIL
function stateful:point/options {id:"d",radius100:400,height100:200}
execute if data storage stateful:points points.d{radius:4.0d,height:2.0d} run say [SF3_TEST] extra_point_custom_bounds PASS
execute unless data storage stateful:points points.d{radius:4.0d,height:2.0d} run say [SF3_TEST] extra_point_custom_bounds FAIL
function stateful:point/remove {id:"d"}
function stateful:game/validate
execute if score #valid sf1_rt matches 1 run say [SF3_TEST] disabled_point_not_required PASS
execute unless score #valid sf1_rt matches 1 run say [SF3_TEST] disabled_point_not_required FAIL
data remove storage stateful:points ids[{id:"d"}]
data remove storage stateful:points points.d
function stateful:game/start
