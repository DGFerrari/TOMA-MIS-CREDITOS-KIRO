# Jugadores que acaban de morir (ya reaparecidos gracias a immediate_respawn)
execute as @a[scores={go.deaths=1..},tag=!go.in_cine] at @s run function gameover:start

# Por si alguien muere en medio de la cinemática (ej. /kill)
scoreboard players reset @a[tag=go.in_cine,scores={go.deaths=1..}] go.deaths

# Cinemáticas en curso
execute as @a[tag=go.in_cine] at @s run function gameover:cine/tick
