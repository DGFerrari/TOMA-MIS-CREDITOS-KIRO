# Ha pulsado un logro en el menú (go.mem = nº del logro). Viajar a su recuerdo.
dialog clear @a[tag=go.aud]
execute store result storage gameover:tmp mq.id int 1 run scoreboard players get @s go.id
scoreboard players operation #mi go.tmp = @s go.mem
scoreboard players remove #mi go.tmp 1
execute store result storage gameover:tmp mq.i int 1 run scoreboard players get #mi go.tmp
scoreboard players set @s go.mem 0
scoreboard players enable @s go.mem

function gameover:mem/load with storage gameover:tmp mq
execute unless data storage gameover:tmp mcur.dim run return run function gameover:mem/none

# Guardar el recuerdo elegido y el punto de vuelta (donde está ahora la cámara de la cinemática)
data remove storage gameover:tmp mset
data modify storage gameover:tmp mset.cur set from storage gameover:tmp mcur
data modify storage gameover:tmp mset.back.dim set from entity @s Dimension
data modify storage gameover:tmp mset.back.x set from entity @s Pos[0]
data modify storage gameover:tmp mset.back.y set from entity @s Pos[1]
data modify storage gameover:tmp mset.back.z set from entity @s Pos[2]
function gameover:mem/save with storage gameover:tmp mq

# Viaje (el recuerdo se monta en cuanto el chunk esté cargado)
tag @s remove go.menu
title @a[tag=go.aud] clear
execute as @a[tag=go.aud] run spectate
execute as @a[tag=go.aud] run function gameover:mem/go with storage gameover:tmp mcur
effect give @a[tag=go.aud] minecraft:blindness 1 0 true
playsound minecraft:block.portal.travel master @a[tag=go.aud] ~ ~ ~ 0.3 1.6
scoreboard players set @s go.ph 7
scoreboard players set @s go.pt 0
scoreboard players set @s go.mt -1
