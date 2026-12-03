# Ejecutado como el jugador: guarda los bloques de un cubo de 9x9x9 a su alrededor como estructura en memoria
scoreboard players add #snapid go.tmp 1
data remove storage gameover:tmp phc
execute store result storage gameover:tmp phc.n int 1 run scoreboard players get #snapid go.tmp
execute align xyz positioned ~-4 ~-4 ~-4 summon minecraft:marker run function gameover:mem/photo/origin
function gameover:mem/photo/capture_m with storage gameover:tmp phc
