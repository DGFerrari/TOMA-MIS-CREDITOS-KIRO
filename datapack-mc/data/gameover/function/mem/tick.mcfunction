# Fase 7: viendo el recuerdo de un logro. go.mt = -1 mientras se carga; después, ticks en la escena.
execute store result storage gameover:tmp mq.id int 1 run scoreboard players get @s go.id
function gameover:mem/get with storage gameover:tmp mq

# Montar la escena en cuanto el chunk esté cargado (si en 10 s no carga, volver al menú)
execute if score @s go.mt matches -1 if score @s go.pt matches 2.. run function gameover:mem/try_scene with storage gameover:tmp mc.cur
execute if score @s go.mt matches -1 if score @s go.pt matches 200.. run return run function gameover:mem/exit
execute if score @s go.mt matches -1 run return 0
scoreboard players add @s go.mt 1

# Volver: shift (se suelta de la cámara, que sigue girando) o el botón del chat.
# Se comprueba antes de mover la cámara este tick.
execute if score @s go.mt matches 12.. at @e[tag=go.mcam,tag=go.mine,limit=1] unless entity @s[distance=..0.002] run return run function gameover:mem/exit
execute if score @s go.mem matches 9999 run return run function gameover:mem/exit

# Reproducir los últimos segundos (jugador y mobs se mueven)
function gameover:mem/replay

# Órbita lenta alrededor del jugador del recuerdo (le sigue si se mueve)
execute as @e[tag=go.mpiv,tag=go.mine,limit=1] at @s positioned as @e[tag=go.mbody,tag=go.mine,limit=1] run tp @s ~ ~ ~ ~0.5 ~
execute at @e[tag=go.mpiv,tag=go.mine,limit=1] rotated as @e[tag=go.mpiv,tag=go.mine,limit=1] run tp @e[tag=go.mcam,tag=go.mine,limit=1] ^ ^1.6 ^-3.6 facing ~ ~1.2 ~
execute at @e[tag=go.mbody,tag=go.mine,limit=1] run tp @e[tag=go.mtext,tag=go.mine,limit=1] ~ ~2.45 ~

# Enganche a la cámara del recuerdo (y re-enganche por si el cliente aún no la conocía)
execute if score @s go.mt matches 2 run spectate @e[tag=go.mcam,tag=go.mine,limit=1] @s
execute if score @s go.mt matches 7 run spectate
execute if score @s go.mt matches 7 run spectate @e[tag=go.mcam,tag=go.mine,limit=1] @s

# Destellos y acciones en bucle
function gameover:mem/fx

# Aviso encima de la hotbar
scoreboard players operation #mm go.tmp = @s go.mt
scoreboard players operation #mm go.tmp %= #40 go.tmp
execute if score #mm go.tmp matches 1 run title @a[tag=go.aud] actionbar ["",{text:"Recuerdo  ·  Pulsa ",color:"gray"},{keybind:"key.sneak",color:"yellow",bold:true},{text:" para volver al menú",color:"gray"}]
