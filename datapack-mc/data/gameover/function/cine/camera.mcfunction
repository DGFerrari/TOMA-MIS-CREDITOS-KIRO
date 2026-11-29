# Órbita: el pivote gira y la cámara se coloca detrás de él mirando al cuerpo
execute if score #t go.tmp matches ..159 as @e[tag=go.pivot,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ ~1.2 ~
execute if score #t go.tmp matches 160..174 as @e[tag=go.pivot,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ ~4 ~
execute if score #t go.tmp matches 175.. as @e[tag=go.pivot,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ ~0.3 ~

# Distancia (centésimas): se acerca de 4.5 a 2.9 bloques durante los primeros 80 ticks
scoreboard players operation #x go.tmp = #t go.tmp
execute if score #x go.tmp matches 81.. run scoreboard players set #x go.tmp 80
scoreboard players operation #x go.tmp *= #2 go.tmp
scoreboard players set #d go.tmp 450
scoreboard players operation #d go.tmp -= #x go.tmp

# Altura (centésimas): 1.6 bloques + la mitad de la altura del cuerpo (caídas, explosión, vacío...)
scoreboard players set #h go.tmp 160
scoreboard players operation #bh2 go.tmp = @s go.bh
scoreboard players operation #bh2 go.tmp /= #2 go.tmp
scoreboard players operation #h go.tmp += #bh2 go.tmp
# En el lanzamiento crece de forma cuadrática
execute if score #t go.tmp matches 161.. run function gameover:cine/launch_height
# Temblor de cámara (impactos)
execute if score @s go.shake matches 1.. run function gameover:cine/shake

# Punto al que mira: 0.4 bloques sobre el pivote, siguiendo al cuerpo
scoreboard players set #lh go.tmp 40
scoreboard players operation #lh go.tmp += @s go.bh

execute store result storage gameover:tmp cam.d double 0.01 run scoreboard players get #d go.tmp
execute store result storage gameover:tmp cam.h double 0.01 run scoreboard players get #h go.tmp
execute store result storage gameover:tmp cam.lh double 0.01 run scoreboard players get #lh go.tmp
function gameover:cine/move_camera with storage gameover:tmp cam
