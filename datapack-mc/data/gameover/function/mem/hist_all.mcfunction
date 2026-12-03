# Cada segundo: foto de cada jugador vivo y su alrededor (memoria de los últimos 5 s)
scoreboard players set #hist go.tmp 0
scoreboard players set #wantnbt go.tmp 0
execute as @a[tag=!go.in_cine,gamemode=!spectator,scores={go.id=1..}] at @s run function gameover:mem/hist_push
