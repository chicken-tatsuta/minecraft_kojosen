execute unless data storage stateful:lab {allowed:1b} run return fail
execute if score point.a sf3_owner matches 1 run say [SF3_TEST] real_tick_200_capture PASS
execute unless score point.a sf3_owner matches 1 run say [SF3_TEST] real_tick_200_capture FAIL
execute if entity @e[type=minecraft:text_display,tag=sf3_a] run say [SF3_TEST] text_display_created PASS
execute unless entity @e[type=minecraft:text_display,tag=sf3_a] run say [SF3_TEST] text_display_created FAIL
execute if entity @e[type=minecraft:block_display,tag=sf3_a] run say [SF3_TEST] flag_display_created PASS
execute unless entity @e[type=minecraft:block_display,tag=sf3_a] run say [SF3_TEST] flag_display_created FAIL
execute store result score #v sf3_test run bossbar get stateful:point/a players
execute if score #v sf3_test matches 1 run say [SF3_TEST] local_bar_only_one_player PASS
execute unless score #v sf3_test matches 1 run say [SF3_TEST] local_bar_only_one_player FAIL
execute store result score #v sf3_test run bossbar get stateful:clock players
execute if score #v sf3_test matches 6 run say [SF3_TEST] global_hud_six_players PASS
execute unless score #v sf3_test matches 6 run say [SF3_TEST] global_hud_six_players FAIL
