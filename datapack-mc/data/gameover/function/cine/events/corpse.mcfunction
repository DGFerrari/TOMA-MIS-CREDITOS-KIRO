# Cuando desaparece el cuerpo que muere, dejamos un cadáver en el suelo.
# En el vacío no hay cadáver, y si ya se creó antes (explosión) no se duplica.
execute if score #k go.tmp matches 8 run return 0
execute if entity @e[tag=go.corpse,tag=go.mine] run return 0

execute at @e[tag=go.pivot,tag=go.mine,limit=1] run function gameover:scene/spawn_mannequin
# Pose: boca abajo tras caída o ahogado, boca arriba en el resto
data modify entity @e[tag=go.new,type=minecraft:mannequin,limit=1] pose set value "sleeping"
execute if score #k go.tmp matches 1 run data modify entity @e[tag=go.new,type=minecraft:mannequin,limit=1] pose set value "swimming"
execute if score #k go.tmp matches 6 run data modify entity @e[tag=go.new,type=minecraft:mannequin,limit=1] pose set value "swimming"
tag @e[tag=go.new] add go.corpse
tag @e[tag=go.new] remove go.new
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:soul ~ ~0.3 ~ 0.3 0.1 0.3 0.02 12 force @s
