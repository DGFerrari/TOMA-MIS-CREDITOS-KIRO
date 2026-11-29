# Cámara de la cinemática. Todo lo que cambia se suaviza para que no haya saltos de ángulo:
#  - velocidad de giro (go.cys), distancia (go.cd), altura (go.ch), altura del punto mirado (go.clh)
#  - el punto al que mira (go.lx/ly/lz) persigue al foco con retraso en vez de pegarse a él

# Foco: sigue al cuerpo vivo; si ya no está, al cadáver; si no hay ninguno, se queda donde estaba.
execute if score #k go.tmp matches 10 run tp @e[tag=go.focus,tag=go.mine,limit=1] @e[tag=go.pivot,tag=go.mine,limit=1]
execute unless score #k go.tmp matches 10 if entity @e[tag=go.body,tag=go.mine] run tp @e[tag=go.focus,tag=go.mine,limit=1] @e[tag=go.body,tag=go.mine,limit=1]
execute unless score #k go.tmp matches 10 unless entity @e[tag=go.body,tag=go.mine] if entity @e[tag=go.corpse,tag=go.mine] run tp @e[tag=go.focus,tag=go.mine,limit=1] @e[tag=go.corpse,tag=go.mine,limit=1]

# ---- Objetivos (centésimas) ----
# Velocidad de giro en centésimas de grado por tick
scoreboard players set #ys go.tmp 60
execute if score @s go.ph matches 1..3 run scoreboard players set #ys go.tmp 40
execute if score @s go.ph matches 4.. run scoreboard players set #ys go.tmp 25

# Distancia y altura. Fase 0: se acerca de 4.5 a 2.9 bloques durante los primeros 80 ticks
scoreboard players operation #x go.tmp = #t go.tmp
execute if score #x go.tmp matches 81.. run scoreboard players set #x go.tmp 80
scoreboard players operation #x go.tmp *= #2 go.tmp
scoreboard players set #d go.tmp 450
scoreboard players operation #d go.tmp -= #x go.tmp
scoreboard players set #h go.tmp 160
execute if score #k go.tmp matches 1 if score #t go.tmp matches ..30 run scoreboard players set #h go.tmp 60
execute if score #k go.tmp matches 10 run scoreboard players set #d go.tmp 560
execute if score @s go.ph matches 1..2 run scoreboard players set #d go.tmp 600
execute if score @s go.ph matches 1..2 run scoreboard players set #h go.tmp 700
execute if score @s go.ph matches 3 run scoreboard players set #d go.tmp 380
execute if score @s go.ph matches 3 run scoreboard players set #h go.tmp 280
execute if score @s go.ph matches 4.. run scoreboard players set #d go.tmp 1400
execute if score @s go.ph matches 4.. run scoreboard players set #h go.tmp 2000
execute if score @s go.ph matches 4.. if score #k go.tmp matches 10 run scoreboard players set #d go.tmp 600
execute if score @s go.ph matches 4.. if score #k go.tmp matches 10 run scoreboard players set #h go.tmp 4000

# Altura del punto mirado: pecho de pie, suelo cuando ya ha caído
scoreboard players set #lh go.tmp 90
execute if score #t go.tmp matches 72.. run scoreboard players set #lh go.tmp 35
execute if score #k go.tmp matches 10 run scoreboard players set #lh go.tmp 110

# Posición del foco (centésimas)
execute store result score #fx go.tmp run data get entity @e[tag=go.focus,tag=go.mine,limit=1] Pos[0] 100
execute store result score #fy go.tmp run data get entity @e[tag=go.focus,tag=go.mine,limit=1] Pos[1] 100
execute store result score #fz go.tmp run data get entity @e[tag=go.focus,tag=go.mine,limit=1] Pos[2] 100

# Primer tick: empezar ya en el objetivo
execute if score #t go.tmp matches ..1 run function gameover:cine/cam_init

# Suavizado
function gameover:cine/cam_smooth
scoreboard players operation #d go.tmp = @s go.cd
scoreboard players operation #h go.tmp = @s go.ch
scoreboard players operation #lh go.tmp = @s go.clh

# Giro del pivote con la velocidad suavizada
execute store result storage gameover:tmp cam.ys double 0.01 run scoreboard players get @s go.cys
function gameover:cine/spin with storage gameover:tmp cam

# Temblor de cámara (impactos)
execute if score @s go.shake matches 1.. run function gameover:cine/shake

execute store result storage gameover:tmp cam.d double 0.01 run scoreboard players get #d go.tmp
execute store result storage gameover:tmp cam.h double 0.01 run scoreboard players get #h go.tmp
execute store result storage gameover:tmp cam.lh double 0.01 run scoreboard players get #lh go.tmp
execute store result storage gameover:tmp cam.lx double 0.01 run scoreboard players get @s go.lx
execute store result storage gameover:tmp cam.ly double 0.01 run scoreboard players get @s go.ly
execute store result storage gameover:tmp cam.lz double 0.01 run scoreboard players get @s go.lz
execute unless score @s go.ph matches 4.. run function gameover:cine/move_camera with storage gameover:tmp cam
execute if score @s go.ph matches 4.. unless score #k go.tmp matches 10 run function gameover:cine/move_camera with storage gameover:tmp cam
execute if score @s go.ph matches 4.. if score #k go.tmp matches 10 run function gameover:cine/cam_horizon
