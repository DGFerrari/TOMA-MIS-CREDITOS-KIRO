# Plano final: volver a la escena de victoria (los dos jugadores) con el tiempo total
execute store result storage gameover:tmp mq.id int 1 run scoreboard players get @s go.id
function gameover:mem/get with storage gameover:tmp mq
function gameover:mem/clear
tag @s add go.rfin
spectate
function gameover:mem/back with storage gameover:tmp mc.back
effect clear @s minecraft:night_vision
effect give @s minecraft:blindness 1 0 true
scoreboard players set @s go.mt -1
