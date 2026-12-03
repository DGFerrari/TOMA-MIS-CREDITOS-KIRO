# Nuevo plano: quitar el anterior, cargar el recuerdo nº #ri y viajar allí
function gameover:mem/clear
execute store result storage gameover:tmp rq.id int 1 run scoreboard players get @s go.id
execute store result storage gameover:tmp rq.i int 1 run scoreboard players get #ri go.tmp
function gameover:roll/shot_load with storage gameover:tmp rq
execute as @a[tag=go.aud] run spectate
execute as @a[tag=go.aud] run function gameover:mem/go with storage gameover:tmp mcur
effect give @a[tag=go.aud] minecraft:blindness 1 0 true
scoreboard players set @s go.mt -1
