# Fase 9: Staff Roll. go.pt = ticks desde que empezó la canción (empieza en 1).
#  pt 2 .. 2+rn*rl : un plano por recuerdo (go.rl ticks cada uno)
#  después        : plano final en la escena de victoria con el tiempo total
#  pt 4142        : acaba la canción -> esperar shift -> menú
execute if score @s go.pt matches 1 run function gameover:roll/start
# Botón [SALTAR] del chat (trigger, sin OP)
execute if score @s go.skip matches 1.. run function gameover:roll/skip

# Que no se cuele la música normal del juego
scoreboard players operation #rmu go.tmp = @s go.pt
scoreboard players operation #rmu go.tmp %= #200 go.tmp
execute if score #rmu go.tmp matches 0 run stopsound @a[tag=go.aud] music

scoreboard players operation #rend go.tmp = @s go.rn
scoreboard players operation #rend go.tmp *= @s go.rl
scoreboard players add #rend go.tmp 2
execute unless entity @s[tag=go.rfin] if score @s go.pt matches 2.. if score @s go.pt < #rend go.tmp run function gameover:roll/shots
execute unless entity @s[tag=go.rfin] if score @s go.pt matches 2.. if score @s go.pt >= #rend go.tmp run function gameover:roll/final_start
execute if entity @s[tag=go.rfin] run function gameover:roll/final_tick
# Música: un trozo de 2.5 s cada 50 ticks, DESPUÉS de los viajes de este tick
# (cambiar de dimensión corta los sonidos; así el trozo nuevo ya suena en el sitio nuevo)
scoreboard players operation #mc go.tmp = @s go.pt
scoreboard players remove #mc go.tmp 2
scoreboard players operation #mr go.tmp = #mc go.tmp
scoreboard players operation #mr go.tmp %= #50 go.tmp
execute unless entity @s[tag=go.rskip] if score #mc go.tmp matches 0..4139 if score #mr go.tmp matches 0 run function gameover:roll/music

execute if score @s go.pt matches 4142.. run function gameover:roll/end
