execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless entity @a[name=SF3_R1] run return run schedule function stateful:test/phase3/ready 1s replace
execute unless entity @a[name=SF3_R2] run return run schedule function stateful:test/phase3/ready 1s replace
execute unless entity @a[name=SF3_R3] run return run schedule function stateful:test/phase3/ready 1s replace
execute unless entity @a[name=SF3_B1] run return run schedule function stateful:test/phase3/ready 1s replace
execute unless entity @a[name=SF3_B2] run return run schedule function stateful:test/phase3/ready 1s replace
execute unless entity @a[name=SF3_B3] run return run schedule function stateful:test/phase3/ready 1s replace
scoreboard objectives add sf3_test dummy
tag SF3_R1 add sf3_bot
tag SF3_R2 add sf3_bot
tag SF3_R3 add sf3_bot
tag SF3_B1 add sf3_bot
tag SF3_B2 add sf3_bot
tag SF3_B3 add sf3_bot
data modify storage stateful:config values.test_mode set value 0
data modify storage stateful:config values.countdown_seconds set value 1
function stateful:config/apply
execute as @a[name=SF3_R1] run function stateful:team/join_red
execute as @a[name=SF3_R2] run function stateful:team/join_red
execute as @a[name=SF3_R3] run function stateful:team/join_red
execute as @a[name=SF3_B1] run function stateful:team/join_blue
execute as @a[name=SF3_B2] run function stateful:team/join_blue
execute as @a[name=SF3_B3] run function stateful:team/join_blue
execute as @a[name=SF3_R1] run function stateful:champion/select/assassin
execute as @a[name=SF3_R2] run function stateful:champion/select/mage
execute as @a[name=SF3_R3] run function stateful:champion/select/support
execute as @a[name=SF3_B1] run function stateful:champion/select/assassin
execute as @a[name=SF3_B2] run function stateful:champion/select/mage
execute as @a[name=SF3_B3] run function stateful:champion/select/tank
tp SF3_R1 -16.000 -60.000 0.000
execute as SF3_R1 run function stateful:field/set_red_spawn
tp SF3_R1 64.000 -60.000 0.000
execute as SF3_R1 run function stateful:field/set_blue_spawn
tp SF3_R1 0.000 -60.000 24.000
execute as SF3_R1 run function stateful:field/set_lobby
tp SF3_R1 24.000 -50.000 0.000
execute as SF3_R1 run function stateful:field/set_spectator
tp SF3_R1 0.000 -60.000 0.000
execute as SF3_R1 run function stateful:field/point/a/set
tp SF3_R1 24.000 -60.000 0.000
execute as SF3_R1 run function stateful:field/point/b/set
tp SF3_R1 48.000 -60.000 0.000
## C is inactive in the two-point ruleset
function stateful:point/mode_conquest
say [SF3_READY] six champions and AB registered
