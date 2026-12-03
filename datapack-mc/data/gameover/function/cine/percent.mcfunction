# Porcentaje de logros completados (queda en pantalla hasta abrir el menú)
# Victoria: en vez del porcentaje, el tiempo que costó completarlo todo
execute if score @s go.kind matches 10 run return run function gameover:roll/time_title
function gameover:death/load
title @a[tag=go.aud] times 20 1000000 20
function gameover:cine/percent_m with storage gameover:tmp sum
playsound minecraft:block.beacon.power_select master @a[tag=go.aud] ~ ~ ~ 1 1
