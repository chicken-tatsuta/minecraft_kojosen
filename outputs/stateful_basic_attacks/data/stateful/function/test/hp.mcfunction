execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
title @s actionbar [{"text":"HP "},{"score":{"name":"@s","objective":"sf0_hp"}},{"text":" / "},{"score":{"name":"@s","objective":"sf0_max"}}]
