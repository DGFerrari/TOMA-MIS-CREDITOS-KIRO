# Ejecutado como el jugador recién reaparecido: guarda dónde está en storage gameover:respawn p<id>
data remove storage gameover:tmp rs
data modify storage gameover:tmp rs.dim set from entity @s Dimension
data modify storage gameover:tmp rs.x set from entity @s Pos[0]
data modify storage gameover:tmp rs.y set from entity @s Pos[1]
data modify storage gameover:tmp rs.z set from entity @s Pos[2]
data modify storage gameover:tmp rs.yaw set from entity @s Rotation[0]
data modify storage gameover:tmp rs.pitch set from entity @s Rotation[1]
execute store result storage gameover:tmp rs.id int 1 run scoreboard players get @s go.id
function gameover:util/save_respawn_m with storage gameover:tmp rs
