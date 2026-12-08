execute unless data storage stateful:lab {allowed:1b} run return fail
function stateful:champion/test/enter
function stateful:champion/test/auto/assassin
function stateful:champion/test/auto/mage
function stateful:champion/test/auto/tank
function stateful:champion/test/auto/support
function stateful:champion/select/assassin
function stateful:champion/select/assassin
execute store result score #actual sf2_rt run attribute @s minecraft:max_health get 1000
execute if score #actual sf2_rt matches 16000 run say [SF2_TEST] repeat_select_no_accumulation PASS
execute unless score #actual sf2_rt matches 16000 run say [SF2_TEST] repeat_select_no_accumulation FAIL
function stateful:champion/test/exit
execute store result score #actual sf2_rt run attribute @s minecraft:max_health base get 1000
execute if score #actual sf2_rt matches 20000 run say [SF2_TEST] exit_restores_hp_base PASS
execute unless score #actual sf2_rt matches 20000 run say [SF2_TEST] exit_restores_hp_base FAIL
execute store result score #actual sf2_rt run attribute @s minecraft:armor base get 1000
execute if score #actual sf2_rt matches 0 run say [SF2_TEST] exit_restores_armor_base PASS
execute unless score #actual sf2_rt matches 0 run say [SF2_TEST] exit_restores_armor_base FAIL
execute store result score #actual sf2_rt run clear @s *[minecraft:custom_data~{stateful_champion:1b}] 0
execute if score #actual sf2_rt matches 0 run say [SF2_TEST] exit_removes_champion_items PASS
execute unless score #actual sf2_rt matches 0 run say [SF2_TEST] exit_removes_champion_items FAIL
say [SF2_TEST] ATTRIBUTE SUITE COMPLETE
