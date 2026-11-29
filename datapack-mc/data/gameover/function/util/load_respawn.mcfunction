# Ejecutado como el jugador al terminar la cinemática: lo lleva a su punto de reaparición guardado
data remove storage gameover:tmp rs
execute store result storage gameover:tmp rsid.id int 1 run scoreboard players get @s go.id
function gameover:util/load_respawn_m with storage gameover:tmp rsid
execute if data storage gameover:tmp rs.dim run function gameover:util/tp_respawn with storage gameover:tmp rs
