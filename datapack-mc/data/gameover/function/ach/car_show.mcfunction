# Macro: $(key) $(icon) $(who) $(time) $(n) $(total) $(pitch)
title @a[tag=go.aud] times 0 30 5
$title @a[tag=go.aud] subtitle {translate:"$(key)",color:"yellow"}
$title @a[tag=go.aud] title ["",{text:"🏆 ",color:"gold"},{text:"$(n)",color:"gold",bold:true},{text:" / $(total)",color:"gray"}]
$title @a[tag=go.aud] actionbar ["",{text:"👤 ",color:"gray"},{text:"$(who)",color:"aqua"},{text:"   ⏱ ",color:"gray"},{text:"$(time)",color:"green"}]

# Icono nuevo: entra por la derecha (fuera de pantalla) y se desliza al centro, debajo del texto
$execute at @e[tag=go.cam,tag=go.mine,limit=1] rotated as @e[tag=go.cam,tag=go.mine,limit=1] run summon minecraft:item_display ^-2.6 ^-0.55 ^1.6 {Tags:["go.scene","go.icon","go.new"],billboard:"center",teleport_duration:1,brightness:{sky:15,block:15},item:{id:"$(icon)",count:1},transformation:{left_rotation:[0f,1f,0f,0f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.55f,0.55f,0.55f]}}
scoreboard players operation @e[tag=go.new] go.id = @s go.id
scoreboard players set @e[tag=go.new] go.cx -260
scoreboard players set @e[tag=go.new] go.tx 0
tag @e[tag=go.new] add go.mine
tag @e[tag=go.new] remove go.new

$playsound minecraft:entity.experience_orb.pickup master @a[tag=go.aud] ~ ~ ~ 0.6 $(pitch)
