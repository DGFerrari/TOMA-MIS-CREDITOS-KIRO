# Órbita: el pivote gira y la cámara se coloca detrás de él mirando al cuerpo
execute if score #t go.tmp matches ..159 as @e[tag=go.pivot,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ ~1.2 ~
execute if score #t go.tmp matches 160.. as @e[tag=go.pivot,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ ~4 ~

# Distancia (centésimas): se acerca de 4.5 a 2.9 bloques durante los primeros 80 ticks
scoreboard players operation #x go.tmp = #t go.tmp
execute if score #x go.tmp matches 81.. run scoreboard players set #x go.tmp 80
scoreboard players operation #x go.tmp *= #2 go.tmp
scoreboard players set #d go.tmp 450
scoreboard players operation #d go.tmp -= #x go.tmp

# Altura (centésimas): 1.6 bloques; en el lanzamiento crece de forma cuadrática
scoreboard players set #h go.tmp 160
execute if score #t go.tmp matches 161.. run function gameover:cine/launch_height

execute store result storage gameover:tmp cam.d double 0.01 run scoreboard players get #d go.tmp
execute store result storage gameover:tmp cam.h double 0.01 run scoreboard players get #h go.tmp
function gameover:cine/move_camera with storage gameover:tmp cam
