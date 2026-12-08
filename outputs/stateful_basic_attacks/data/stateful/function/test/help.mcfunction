execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
tellraw @s {"text":"Phase0: setup / join_red / join_blue / bots / bots_stop / bots_attack / bots_hurt / inspect / kit / kit_extra / duplicate / kit_clear / stats / stats_view / stats_reset / heal / cooldown / reset / bots_remove. Run /function stateful:test/<name>. TEST WORLD ONLY."}
