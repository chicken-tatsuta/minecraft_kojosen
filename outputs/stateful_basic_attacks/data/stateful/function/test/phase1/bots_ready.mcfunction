execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless entity @a[name=SF1_Red] run return run schedule function stateful:test/phase1/bots_ready 1s replace
function stateful:point/mode_tdm
execute unless entity @a[name=SF1_Blue] run return run schedule function stateful:test/phase1/bots_ready 1s replace
execute as @a[name=SF1_Red] run function stateful:team/join_red
execute as @a[name=SF1_Blue] run function stateful:team/join_blue
function stateful:test/phase1/test_mode
execute as @a[name=SF1_Red] run function stateful:champion/select/tank
execute as @a[name=SF1_Blue] run function stateful:champion/select/mage
say [STATEFUL] Test bots ready. Join red/blue then game/start.
