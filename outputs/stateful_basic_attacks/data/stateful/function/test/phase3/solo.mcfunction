execute unless data storage stateful:lab {allowed:1b} run return fail
execute unless score #state sf1_rt matches 0 run return fail
function stateful:test/phase3/bots
tellraw @s {text:"A=(0,-60,0) B=(24,-60,0) C=(48,-60,0) の平坦試験ワールド専用。6体BOTを準備中。人間参加は準備後に /function stateful:test/phase3/play。",color:"yellow"}
