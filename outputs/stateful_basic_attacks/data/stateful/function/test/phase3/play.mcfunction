execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
execute unless entity @s[type=minecraft:player] run return fail
execute unless entity @a[name=SF3_B3] run return fail
execute as @a[name=SF3_R3] run function stateful:team/leave
player SF3_R3 kill
function stateful:team/join_red
execute unless entity @s[tag=sf1_enrolled,team=stateful_red] run return fail
function stateful:champion/select/support
tellraw @s {text:"REDの3人目として参加。/trigger sf2_pick set 3 でTankへ変更可（Assassin/Mageは味方BOTと重複）。/function stateful:game/start で開始。",color:"green"}
