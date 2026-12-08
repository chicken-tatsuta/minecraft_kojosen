execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless entity @a[name=S2_R1] run return run schedule function stateful:champion/test/auto/select_teams 1s replace
execute unless entity @a[name=S2_R2] run return run schedule function stateful:champion/test/auto/select_teams 1s replace
execute unless entity @a[name=S2_B1] run return run schedule function stateful:champion/test/auto/select_teams 1s replace
execute unless entity @a[name=S2_B2] run return run schedule function stateful:champion/test/auto/select_teams 1s replace
execute as @a[name=S2_R1] run function stateful:team/join_red
execute as @a[name=S2_R2] run function stateful:team/join_red
execute as @a[name=S2_B1] run function stateful:team/join_blue
execute as @a[name=S2_B2] run function stateful:team/join_blue
execute as @a[name=S2_R1] run function stateful:champion/select/mage
execute as @a[name=S2_R2] run function stateful:champion/select/mage
execute if score S2_R2 sf2_role matches 0 run say [SF2_TEST] same_team_duplicate_rejected PASS
execute unless score S2_R2 sf2_role matches 0 run say [SF2_TEST] same_team_duplicate_rejected FAIL
execute as @a[name=S2_R2] run function stateful:champion/select/assassin
execute as @a[name=S2_B1] run function stateful:champion/select/mage
execute if score S2_B1 sf2_role matches 2 run say [SF2_TEST] opposite_team_same_role_allowed PASS
execute unless score S2_B1 sf2_role matches 2 run say [SF2_TEST] opposite_team_same_role_allowed FAIL
function stateful:config/set {key:"allow_duplicates",value:1}
execute as @a[name=S2_R2] run function stateful:champion/select/mage
execute if score S2_R2 sf2_role matches 2 run say [SF2_TEST] duplicate_config_allows_role PASS
execute unless score S2_R2 sf2_role matches 2 run say [SF2_TEST] duplicate_config_allows_role FAIL
function stateful:config/set {key:"allow_duplicates",value:0}
execute as @a[name=S2_B2] run function stateful:champion/select/support
function stateful:game/start
execute if score #state sf1_rt matches 0 run say [SF2_TEST] start_rejects_duplicate_roster PASS
execute unless score #state sf1_rt matches 0 run say [SF2_TEST] start_rejects_duplicate_roster FAIL
execute as @a[name=S2_R2] run function stateful:champion/select/tank
player S2_R1 kill
schedule function stateful:champion/test/auto/offline_reservation 1s replace
