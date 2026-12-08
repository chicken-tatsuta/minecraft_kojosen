function stateful:game/start
execute if score #state sf1_rt matches 2 run scoreboard players set #phase sfui_rt 2
execute unless score #state sf1_rt matches 2 run scoreboard players set @a[tag=sfui_play] sfui_ready 0
execute unless score #state sf1_rt matches 2 run tellraw @a[tag=sfui_play] {text:"開始検証に失敗しました。設定を確認してから再度準備完了を押してください。",color:"red"}
