# Cuando desaparece el cuerpo que muere, dejamos un cadáver tumbado en el suelo
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run function gameover:scene/spawn_mannequin
data modify entity @e[tag=go.new,type=minecraft:mannequin,limit=1] pose set value "sleeping"
tag @e[tag=go.new] add go.corpse
tag @e[tag=go.new] remove go.new
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:soul ~ ~0.3 ~ 0.3 0.1 0.3 0.02 12 force @s
