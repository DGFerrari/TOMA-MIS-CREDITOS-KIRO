# Ejecutado cada tick como el jugador en cinemática.
# Fases (go.ph, con su propio contador go.pt):
#   0 muerte + GAME OVER   1 círculo y flecha (3 s)   2 carrusel de logros
#   3 observar el cadáver  4 la cámara sube al cielo (noche, fuegos, porcentaje)
#   5 esperar a que pulse shift   6 menú final
function gameover:util/tag_mine
# Público de la cinemática: el protagonista y los espectadores (títulos, sonidos, partículas, menú)
tag @a remove go.aud
tag @s add go.aud
tag @a[tag=go.watch] add go.aud

scoreboard players add @s go.timer 1
scoreboard players add @s go.ph 0
scoreboard players add @s go.pt 1
scoreboard players operation #t go.tmp = @s go.timer
scoreboard players operation #k go.tmp = @s go.kind
scoreboard players operation #m20 go.tmp = #t go.tmp
scoreboard players operation #m20 go.tmp %= #20 go.tmp

# Fase 5: abrir el menú al pulsar shift (o con el botón del chat, por si acaso).
# Mientras miras por la cámara el servidor te pega a ella cada tick; al pulsar shift te sueltas
# y la cámara (que sigue girando) se separa de ti. Esa separación es la señal.
# (El flag "is_sneaking" no sirve: en espectador nunca se pone la pose de agachado.)
execute if score @s go.ph matches 5 if score @s go.pt matches 4.. at @e[tag=go.cam,tag=go.mine,limit=1] unless entity @s[distance=..0.002] run function gameover:menu/open
execute if score @s go.ph matches 5 if score @s go.respawn matches 1.. run function gameover:menu/open

# Mantener al jugador pegado a la cámara (también si pulsa shift para salir).
# Re-enganche: si el cliente aún no conocía la cámara cuando llegó la orden, la ignoraba.
scoreboard players operation #m40 go.tmp = #t go.tmp
scoreboard players operation #m40 go.tmp %= #40 go.tmp
execute if score #t go.tmp matches 3 run spectate
execute if score #t go.tmp matches 8 run spectate
execute if score #t go.tmp matches 20 run spectate
execute if score #t go.tmp matches 45 run spectate
# (En la fase 5 no se re-engancha cada tick: si no, nunca se notaría que pulsó shift.
#  En las fases 7-8 el jugador está viendo un recuerdo o volviendo de él.)
execute if score #t go.tmp matches 2.. if score @s go.ph matches ..4 run spectate @e[tag=go.cam,tag=go.mine,limit=1] @s
execute if score @s go.ph matches 6 run spectate @e[tag=go.cam,tag=go.mine,limit=1] @s

# Movimiento de cámara (solo si la escena está cargada)
execute if entity @e[tag=go.focus,tag=go.mine] run function gameover:cine/camera

# ---------- Fases 7-8: recuerdo de un logro ----------
execute if score @s go.ph matches 7 run function gameover:mem/tick
execute if score @s go.ph matches 8 run function gameover:mem/return_tick

# ---------- Fase 0: la muerte (20 ticks = 1 segundo) ----------
execute if score #t go.tmp matches 1 run function gameover:cine/events/intro
execute unless score #k go.tmp matches 10 if score #t go.tmp matches ..79 if score #m20 go.tmp matches 0 run playsound minecraft:entity.warden.heartbeat master @a[tag=go.aud] ~ ~ ~ 1 0.7
execute if score #t go.tmp matches ..159 run function gameover:cine/kind/dispatch
execute unless score #k go.tmp matches 10 if score #t go.tmp matches 60 run function gameover:cine/fisheye {s:7}
execute if score #t go.tmp matches 80 run function gameover:cine/events/game_over
execute if score #t go.tmp matches 92 run function gameover:cine/events/corpse
execute if score #t go.tmp matches 125 run function gameover:timer/time_bar
execute if score @s go.ph matches 0 if score #t go.tmp matches 150.. run function gameover:cine/after_death

# ---------- Fase 1: círculo + flecha durante 3 s ----------
execute if score @s go.ph matches 1 if score @s go.pt matches 1 run function gameover:cine/mark_spawn
execute if score @s go.ph matches 1 run function gameover:cine/mark_tick
execute if score @s go.ph matches 1 if score @s go.pt matches 60.. run function gameover:cine/mark_end

# ---------- Fase 2: carrusel de logros ----------
execute if score @s go.ph matches 2 run function gameover:ach/car_tick

# ---------- Fase 3: unos segundos para ver bien el cadáver ----------
execute if score @s go.ph matches 3 if score @s go.pt matches 40.. run function gameover:cine/rise_start

# ---------- Fase 4: sube al cielo, mira al horizonte ----------
execute if score @s go.ph matches 4 if score @s go.pt matches ..30 at @e[tag=go.cam,tag=go.mine,limit=1] run particle minecraft:cloud ~ ~-1 ~ 0.4 0.4 0.4 0.05 6 force @a[tag=go.aud]
execute if score @s go.ph matches 4 if score @s go.pt matches 20 run function gameover:cine/percent
execute if score @s go.ph matches 4 if score @s go.pt matches 45.. run function gameover:cine/wait_start

# Fuegos artificiales en el cielo (fases 4 y 5)
scoreboard players operation #fwm go.tmp = @s go.pt
scoreboard players operation #fwm go.tmp %= #12 go.tmp
execute if score #k go.tmp matches 10 if score @s go.ph matches 4..5 if score #fwm go.tmp matches 0 run function gameover:cine/sky_fw

# ---------- Fase 5: esperar shift ----------
scoreboard players operation #wm go.tmp = @s go.pt
scoreboard players operation #wm go.tmp %= #40 go.tmp
execute if score @s go.ph matches 5 if score #wm go.tmp matches 0 run function gameover:cine/prompt
scoreboard players operation #wm go.tmp = @s go.pt
scoreboard players operation #wm go.tmp %= #140 go.tmp
execute if score @s go.ph matches 5 if score #wm go.tmp matches 0 run function gameover:cine/percent

# ---------- Fase 9: Staff Roll (solo victoria) ----------
execute if score @s go.ph matches 9 run function gameover:roll/tick

# ---------- Fase 6: menú final ----------
execute if score @s go.ph matches 6 run function gameover:menu/tick

# ---------- Espectadores: misma cámara que el protagonista ----------
scoreboard players operation #lph go.tmp = @s go.ph
scoreboard players operation #lmt go.tmp = @s go.mt
scoreboard players set #lfin go.tmp 0
execute if entity @s[tag=go.rfin] run scoreboard players set #lfin go.tmp 1
execute as @a[tag=go.watch] run function gameover:share/follow
