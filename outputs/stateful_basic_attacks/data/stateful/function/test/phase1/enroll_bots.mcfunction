execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless entity @a[name=SF1_Red] run return run schedule function stateful:test/phase1/enroll_bots 1s replace
function stateful:point/mode_tdm
execute unless entity @a[name=SF1_Blue] run return run schedule function stateful:test/phase1/enroll_bots 1s replace
execute as @a[name=SF1_Red] run function stateful:team/join_red
execute as @a[name=SF1_Blue] run function stateful:team/join_blue
data modify storage stateful:config values.time_seconds set value 120
function stateful:config/apply
execute as @a[name=SF1_Red] run function stateful:champion/select/tank
execute as @a[name=SF1_Blue] run function stateful:champion/select/mage
execute as @a[name=SF1_R2] run function stateful:champion/select/assassin
execute as @a[name=SF1_R3] run function stateful:champion/select/support
execute as @a[name=SF1_B2] run function stateful:champion/select/tank
execute as @a[name=SF1_B3] run function stateful:champion/select/support
function stateful:game/start
schedule function stateful:test/phase1/start_result 8s replace
