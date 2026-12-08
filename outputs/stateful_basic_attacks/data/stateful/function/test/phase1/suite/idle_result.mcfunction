execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score stateful:RED sf1_tickets matches 0 run say [SF1_TEST] idle_no_penalty PASS
execute unless score stateful:RED sf1_tickets matches 0 run say [SF1_TEST] idle_no_penalty FAIL
function stateful:config/defaults
function stateful:test/phase1/test_mode
scoreboard players set #suite sf1_rt 0
say [SF1_TEST] SUITE COMPLETE. Test mode enabled; defaults 30/8/1200 restored.
function stateful:game/status
execute as @a[name=SF1_R2] run function stateful:team/join_red
execute as @a[name=SF1_R3] run function stateful:team/join_red
execute as @a[name=SF1_B2] run function stateful:team/join_blue
execute as @a[name=SF1_B3] run function stateful:team/join_blue
execute as @a[name=SF1_Red] run function stateful:champion/select/tank
execute as @a[name=SF1_Blue] run function stateful:champion/select/mage
execute as @a[name=SF1_R2] run function stateful:champion/select/assassin
execute as @a[name=SF1_R3] run function stateful:champion/select/support
execute as @a[name=SF1_B2] run function stateful:champion/select/tank
execute as @a[name=SF1_B3] run function stateful:champion/select/support
