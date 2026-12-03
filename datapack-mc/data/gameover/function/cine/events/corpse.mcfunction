# Cuando desaparece el cuerpo que muere, dejamos un cadáver en el suelo.
# En el vacío no hay cadáver, y si ya se creó antes (explosión) no se duplica.
execute if score #k go.tmp matches 8 run return 0
execute if score #k go.tmp matches 10 run return 0
execute if entity @e[tag=go.corpse,tag=go.mine] run return 0

# Donde cayó el cuerpo (el foco lo ha seguido)
execute at @e[tag=go.focus,tag=go.mine,limit=1] rotated 180 0 run function gameover:scene/spawn_mannequin
# Pose: tirado boca abajo. No se usa "sleeping" porque su caja mide 0.2 bloques y
# Minecraft deja de dibujarlo a ~13 bloques: con la cámara en el cielo el cadáver desaparecía.
data modify entity @e[tag=go.new,type=minecraft:mannequin,limit=1] pose set value "swimming"
tag @e[tag=go.new] add go.corpse
tag @e[tag=go.new] remove go.new
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:soul ~ ~0.3 ~ 0.3 0.1 0.3 0.02 12 force @a[tag=go.aud]