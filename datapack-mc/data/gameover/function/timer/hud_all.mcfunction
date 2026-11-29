# Cada 10 ticks: actualizar el scoreboard lateral de los jugadores que no están en cinemática
scoreboard players set #hud go.tmp 0
execute as @a[tag=!go.in_cine] at @s run function gameover:timer/hud
