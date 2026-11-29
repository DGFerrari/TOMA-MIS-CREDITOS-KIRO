# Macro: $(key) $(icon) $(n) $(total) $(pitch)
title @s times 0 6 2
$title @s subtitle {translate:"$(key)",color:"yellow"}
$title @s title ["",{text:"🏆 ",color:"gold"},{text:"$(n)",color:"gold",bold:true},{text:" / $(total)",color:"gray"}]
$item replace entity @e[tag=go.icon,tag=go.mine,limit=1] contents with $(icon)
$playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.6 $(pitch)
