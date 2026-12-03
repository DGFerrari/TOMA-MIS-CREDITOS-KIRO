# Fin de la canción -> esperar shift (fase 5) y luego el menú de victoria
tag @s remove go.rfin
function gameover:mem/clear
execute unless entity @e[tag=go.cam,tag=go.mine] as @a[tag=go.aud] run function gameover:mem/back with storage gameover:tmp mc.back
function gameover:cine/wait_start
