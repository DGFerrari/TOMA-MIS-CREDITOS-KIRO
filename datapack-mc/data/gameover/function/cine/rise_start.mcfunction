# Fase 3 -> 4: la cámara sale disparada al cielo, se hace de noche y empiezan los fuegos
title @a[tag=go.aud] clear
scoreboard players set @s go.pt 0
scoreboard players set @s go.ph 4
execute store result score @s go.cpi run data get entity @e[tag=go.cam,tag=go.mine,limit=1] Rotation[1] 10
function gameover:cine/events/launch
function gameover:cine/fisheye {s:4}

# Noche (se guarda la hora para devolverla al acabar todas las cinemáticas)
execute unless score #night go.tmp matches 1 in minecraft:overworld store result score #day go.tmp run time query time
execute unless score #night go.tmp matches 1 run scoreboard players set #night go.tmp 1
execute in minecraft:overworld run time set midnight
