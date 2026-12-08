$execute if score $(name) sf1_dead > $(name) sf1_seen run function stateful:game/death with storage stateful:tmp queue[0]
