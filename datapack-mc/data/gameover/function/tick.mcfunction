# Reloj global (lo usan los registros de daño)
scoreboard players add #now go.tmp 1

# Jugadores que acaban de morir (ya reaparecidos gracias a immediate_respawn)
execute as @a[scores={go.deaths=1..},tag=!go.in_cine] at @s run function gameover:start

# Por si alguien muere en medio de la cinemática (ej. /kill)
scoreboard players reset @a[tag=go.in_cine,scores={go.deaths=1..}] go.deaths

# Contador de tiempo vivo (se congela durante la cinemática)
scoreboard players add @a[tag=!go.in_cine] go.life 1

# Scoreboard lateral y logros compartidos cada 10 ticks
scoreboard players add #hud go.tmp 1
execute if score #hud go.tmp matches 10.. run function gameover:ach/sync
execute if score #hud go.tmp matches 10.. run function gameover:timer/hud_all

# Cinemáticas en curso
execute as @a[tag=go.in_cine] at @s run function gameover:cine/tick
