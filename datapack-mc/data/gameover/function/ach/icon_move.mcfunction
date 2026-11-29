# Ejecutado como un icono del carrusel: se acerca a su posición objetivo (go.tx) con suavizado
scoreboard players operation #dx go.tmp = @s go.tx
scoreboard players operation #dx go.tmp -= @s go.cx
scoreboard players operation #dx go.tmp /= #4 go.tmp
execute if score #dx go.tmp matches 0 run scoreboard players operation @s go.cx = @s go.tx
scoreboard players operation @s go.cx += #dx go.tmp
# Ya fuera de la pantalla por la izquierda: borrar
execute if score @s go.cx matches 330.. run return run kill @s
execute store result storage gameover:tmp ic.x double 0.01 run scoreboard players get @s go.cx
function gameover:ach/icon_tp with storage gameover:tmp ic
