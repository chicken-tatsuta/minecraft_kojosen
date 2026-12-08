scoreboard players remove #cd sf1_rt 1
scoreboard players operation #mod sf1_rt = #cd sf1_rt
scoreboard players operation #mod sf1_rt %= #twenty sf1_rt
execute if score #mod sf1_rt matches 0 run function stateful:ui/countdown
execute if score #cd sf1_rt matches ..0 run function stateful:game/begin
