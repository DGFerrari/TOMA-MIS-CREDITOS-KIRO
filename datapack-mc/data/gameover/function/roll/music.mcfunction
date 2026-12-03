# Trozo nº #mc/50 de la canción para todo el público, en su posición actual
scoreboard players operation #mk go.tmp = #mc go.tmp
scoreboard players operation #mk go.tmp /= #50 go.tmp
execute store result storage gameover:tmp mus.k int 1 run scoreboard players get #mk go.tmp
function gameover:roll/music_m with storage gameover:tmp mus
