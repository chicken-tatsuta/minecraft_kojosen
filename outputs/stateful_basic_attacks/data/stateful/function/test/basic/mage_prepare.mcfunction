execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:test/basic/heal
execute as SF3_R1 run function stateful:champion/select/mage
player SF3_R1 hotbar 1
