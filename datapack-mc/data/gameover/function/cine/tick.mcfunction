# Ejecutado cada tick como el jugador en cinemática
function gameover:util/tag_mine

scoreboard players add @s go.timer 1
scoreboard players operation #t go.tmp = @s go.timer
scoreboard players operation #k go.tmp = @s go.kind
scoreboard players operation #m20 go.tmp = #t go.tmp
scoreboard players operation #m20 go.tmp %= #20 go.tmp

# Mantener al jugador pegado a la cámara (también si pulsa shift para salir)
execute if score #t go.tmp matches 2.. run spectate @e[tag=go.cam,tag=go.mine,limit=1] @s

# Movimiento de cámara
function gameover:cine/camera

# ---------- Línea de tiempo (20 ticks = 1 segundo) ----------
execute if score #t go.tmp matches 1 run function gameover:cine/events/intro
execute if score #t go.tmp matches ..79 if score #m20 go.tmp matches 0 run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 1 0.7

# Fase 1: la muerte, distinta según cómo murió (también efectos durante la fase 2)
execute if score #t go.tmp matches ..159 run function gameover:cine/kind/dispatch

# Fase 2: GAME OVER + tiempos
execute if score #t go.tmp matches 80 run function gameover:cine/events/game_over
execute if score #t go.tmp matches 92 run function gameover:cine/events/corpse
execute if score #t go.tmp matches 125 run function gameover:timer/time_bar

# Fase 3: la cámara sale disparada al cielo (~25 bloques) y se queda flotando sobre el cadáver
execute if score #t go.tmp matches 160 run function gameover:cine/events/launch
execute if score #t go.tmp matches 160..174 at @e[tag=go.cam,tag=go.mine,limit=1] run particle minecraft:cloud ~ ~-1 ~ 0.4 0.4 0.4 0.05 6 force @s
execute if score #t go.tmp matches 175 run function gameover:cine/events/hover

# Lente deformada (ojo de pez) en el golpe final y en el lanzamiento
execute if score #t go.tmp matches 60 run function gameover:cine/fisheye {s:7}
execute if score #t go.tmp matches 156 run function gameover:cine/fisheye {s:6}

# Círculo + flecha sobre el cadáver mientras flota
execute if score #t go.tmp matches 175.. run function gameover:cine/mark_tick

# Fase 4: carrusel de logros (uno cada 2 ticks) y después el menú de reaparecer
execute if score #t go.tmp matches 176.. unless entity @s[tag=go.menu] run function gameover:ach/car_tick
execute if score #t go.tmp matches 176.. if entity @s[tag=go.menu] run function gameover:menu/tick
