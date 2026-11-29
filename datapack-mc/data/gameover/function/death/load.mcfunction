# Ejecutado como el jugador: copia su resumen de muerte a storage gameover:tmp sum
data remove storage gameover:tmp sum
execute store result storage gameover:tmp lid.id int 1 run scoreboard players get @s go.id
function gameover:death/load_m with storage gameover:tmp lid
