execute unless data storage stateful:lab {allowed:1b} run return fail
sf_basic_test SF3_R1 heal SF3_R1
sf_basic_test SF3_R1 heal SF3_R2
sf_basic_test SF3_R1 heal SF3_R3
sf_basic_test SF3_R1 heal SF3_B1
sf_basic_test SF3_R1 heal SF3_B2
sf_basic_test SF3_R1 heal SF3_B3
spell_cooldown clear SF3_R1
sf_basic_test SF3_R1 clear SF3_B1
