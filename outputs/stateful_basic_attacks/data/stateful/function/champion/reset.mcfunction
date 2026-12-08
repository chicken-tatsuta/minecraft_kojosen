execute unless score #state sf1_rt matches 0 run return fail
function stateful:champion/common/reset_choice
tellraw @s {"text":"チャンピオン選択を解除しました。"}
