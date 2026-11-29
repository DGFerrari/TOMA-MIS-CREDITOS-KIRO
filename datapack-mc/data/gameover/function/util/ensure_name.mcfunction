# Ejecutado como el jugador (y en su posición).
# Deja su nombre en storage gameover:tmp name (cacheado en gameover:players p<id>.name)
execute unless score @s go.id matches 1.. store result score @s go.id run scoreboard players add #next go.id 1
data remove storage gameover:tmp name
execute store result storage gameover:tmp nid.id int 1 run scoreboard players get @s go.id
function gameover:util/name_load with storage gameover:tmp nid
execute unless data storage gameover:tmp name at @s run function gameover:util/name_fetch
