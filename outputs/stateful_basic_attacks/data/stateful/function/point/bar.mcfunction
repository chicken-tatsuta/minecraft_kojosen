$bossbar set stateful:point/$(id) color white
$bossbar set stateful:point/$(id) players @a[tag=sf3_in_$(id)]
$bossbar set stateful:point/$(id) visible true
$bossbar set stateful:point/$(id) value $(percent)
$bossbar set stateful:point/$(id) name {text:"拠点$(name)：$(caption) $(percent)%",color:"$(color)"}
