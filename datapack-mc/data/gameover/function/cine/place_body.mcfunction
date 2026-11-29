# Coloca el cuerpo sobre el pivote a la altura @s go.bh (centésimas), mirando a #yaw
execute store result storage gameover:tmp body.bh double 0.01 run scoreboard players get @s go.bh
execute store result storage gameover:tmp body.yaw float 1 run scoreboard players get #yaw go.tmp
function gameover:cine/place_body_m with storage gameover:tmp body
