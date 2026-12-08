execute unless score #state sf1_rt matches 3 run return fail
$scoreboard players set #api_delta sf1_rt $(amount)
scoreboard players operation #blue_delta sf1_rt += #api_delta sf1_rt
