# Relojes globales: #now (registros de daño) y #run (tiempo de partida para los logros)
scoreboard players add #now go.tmp 1
scoreboard players add #run go.tmp 1

# Muerte compartida: el primero que muere protagoniza la cinemática y arrastra a los demás;
# los que mueren con él (go.watch) ven su cinemática como espectadores.
execute unless entity @a[tag=go.in_cine,tag=!go.watch] as @a[scores={go.deaths=1..},tag=!go.in_cine,limit=1] at @s run function gameover:share/lead
execute if entity @a[tag=go.in_cine,tag=!go.watch] as @a[scores={go.deaths=1..},tag=!go.in_cine] at @s run function gameover:share/join
# Espectadores sin protagonista (p. ej. se desconectó): reaparecen
execute unless entity @a[tag=go.in_cine,tag=!go.watch] as @a[tag=go.watch] at @s run function gameover:share/end

# Por si alguien muere en medio de la cinemática (ej. /kill)
scoreboard players reset @a[tag=go.in_cine,scores={go.deaths=1..}] go.deaths

# Borrar logros de todos cuando ya han guardado su resumen los que murieron
execute if score #doreset go.tmp matches 1 run function gameover:ach/reset

# Último momento en que cada jugador hizo daño (para el recuerdo: "estaba pegando")
scoreboard players operation @a[scores={go.dmg=1..}] go.atk = #now go.tmp
scoreboard players reset @a[scores={go.dmg=1..}] go.dmg

# Contador de tiempo vivo (se congela durante la cinemática)
scoreboard players add @a[tag=!go.in_cine] go.life 1

# Memoria de los últimos 5 s para los recuerdos (una foto por segundo)
scoreboard players add #hist go.tmp 1
execute if score #hist go.tmp matches 20.. run function gameover:mem/hist_all

# Logros: registro (quién/cuándo), compartidos, victoria; y scoreboard lateral. Cada 10 ticks.
execute unless score #loginit go.tmp matches 1 if entity @a run function gameover:ach/init
scoreboard players add #hud go.tmp 1
execute if score #hud go.tmp matches 10.. run function gameover:ach/detect
execute if score #hud go.tmp matches 10.. run function gameover:ach/sync
execute if score #hud go.tmp matches 10.. if score #logn go.tmp >= #total go.tmp unless score #win go.tmp matches 1.. if entity @a[tag=!go.in_cine] run function gameover:win/check
execute if score #hud go.tmp matches 10.. run function gameover:timer/hud_all

# Cinemáticas en curso
execute as @a[tag=go.in_cine,tag=!go.watch] at @s run function gameover:cine/tick
