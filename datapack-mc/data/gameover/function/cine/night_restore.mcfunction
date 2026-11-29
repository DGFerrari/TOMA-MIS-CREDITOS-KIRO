# Devuelve la hora que había antes de la cinemática
scoreboard players reset #night go.tmp
execute store result storage gameover:tmp tm.t int 1 run scoreboard players get #day go.tmp
function gameover:cine/night_restore_m with storage gameover:tmp tm
