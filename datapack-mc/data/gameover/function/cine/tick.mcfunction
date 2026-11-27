# Ejecutado cada tick como el jugador en cinemática
function gameover:util/tag_mine

scoreboard players add @s go.timer 1
scoreboard players operation #t go.tmp = @s go.timer
scoreboard players operation #m20 go.tmp = #t go.tmp
scoreboard players operation #m20 go.tmp %= #20 go.tmp

# Mantener al jugador pegado a la cámara (también si pulsa shift para salir)
execute if score #t go.tmp matches 2.. run spectate @e[tag=go.cam,tag=go.mine,limit=1] @s

# Movimiento de cámara
function gameover:cine/camera

# ---------- Línea de tiempo (20 ticks = 1 segundo) ----------
execute if score #t go.tmp matches 1 run function gameover:cine/events/intro

# Fase 1: muriendo lentamente
execute if score #t go.tmp matches ..79 if score #m20 go.tmp matches 0 run playsound minecraft:entity.warden.heartbeat master @s ~ ~ ~ 1 0.7
execute if score #t go.tmp matches 5 run function gameover:cine/events/hurt
execute if score #t go.tmp matches 22 run function gameover:cine/events/hurt
execute if score #t go.tmp matches 30 run function gameover:cine/events/kneel
execute if score #t go.tmp matches 39 run function gameover:cine/events/hurt
execute if score #t go.tmp matches 48 run function gameover:cine/events/head_down
execute if score #t go.tmp matches 56 run function gameover:cine/events/hurt
execute if score #t go.tmp matches 72 run function gameover:cine/events/collapse

# Fase 2: GAME OVER
execute if score #t go.tmp matches 80 run function gameover:cine/events/game_over
execute if score #t go.tmp matches 92 run function gameover:cine/events/corpse

# Fase 3: la cámara sale disparada al cielo
execute if score #t go.tmp matches 160 run function gameover:cine/events/launch
execute if score #t go.tmp matches 160..185 at @e[tag=go.cam,tag=go.mine,limit=1] run particle minecraft:cloud ~ ~-1 ~ 0.4 0.4 0.4 0.05 6 force @s
execute if score #t go.tmp matches 185 run effect give @s minecraft:blindness 2 0 true

# Fase 4: reaparecer
execute if score #t go.tmp matches 205.. run function gameover:cine/end
