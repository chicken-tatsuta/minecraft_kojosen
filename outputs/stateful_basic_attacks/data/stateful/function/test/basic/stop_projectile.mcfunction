execute unless data storage stateful:lab {allowed:1b} run return fail
sf_basic_test SF3_R2 mage SF3_B1
execute if entity @e[type=spell_engine:spell_projectile,nbt={"Spell.ID":"stateful:mage/basic_attack"}] run say [SFBA_TEST] projectile_before_stop PASS
execute unless entity @e[type=spell_engine:spell_projectile,nbt={"Spell.ID":"stateful:mage/basic_attack"}] run say [SFBA_TEST] projectile_before_stop FAIL
function stateful:game/stop
execute unless entity @e[type=spell_engine:spell_projectile,nbt={"Spell.ID":"stateful:mage/basic_attack"}] run say [SFBA_TEST] basic_projectile_cleaned_on_finish PASS
execute if entity @e[type=spell_engine:spell_projectile,nbt={"Spell.ID":"stateful:mage/basic_attack"}] run say [SFBA_TEST] basic_projectile_cleaned_on_finish FAIL
execute if score #state sf1_rt matches 4 run say [SFBA_TEST] finished_state_preserved PASS
execute unless score #state sf1_rt matches 4 run say [SFBA_TEST] finished_state_preserved FAIL
function stateful:game/reset
execute if score #state sf1_rt matches 0 run say [SFBA_TEST] reset_idle_preserved PASS
execute unless score #state sf1_rt matches 0 run say [SFBA_TEST] reset_idle_preserved FAIL
