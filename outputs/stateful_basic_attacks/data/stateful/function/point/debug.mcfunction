execute unless score #state sf1_rt matches 0 run return fail
scoreboard players set #debug sf3_rt 600
tellraw @s {text:"30秒間、登録済み拠点の目印と円周を表示します。地形は変更しません。",color:"yellow"}
