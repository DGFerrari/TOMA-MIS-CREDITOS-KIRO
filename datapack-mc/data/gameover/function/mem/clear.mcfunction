# Borra la escena del recuerdo (al vacío antes de matar: así no sueltan objetos) y devuelve los bloques
tp @e[tag=go.memx,tag=go.mine] ~ -1000 ~
kill @e[tag=go.memx,tag=go.mine]
execute store result storage gameover:tmp rq.id int 1 run scoreboard players get @s go.id
function gameover:mem/photo/restore with storage gameover:tmp rq
