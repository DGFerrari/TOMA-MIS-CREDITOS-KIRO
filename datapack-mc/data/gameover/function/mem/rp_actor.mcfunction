# Ejecutado como un actor del recuerdo: busca su UUID original y lo coloca
execute store result storage gameover:tmp ra.i int 1 run scoreboard players get @s go.ai
function gameover:mem/rp_actor_u with storage gameover:tmp ra
