execute unless data storage stateful:lab {allowed:1b} run return fail
execute as @a[tag=!sf1_test_booted] at @s run function stateful:test/phase1/bootstrap
