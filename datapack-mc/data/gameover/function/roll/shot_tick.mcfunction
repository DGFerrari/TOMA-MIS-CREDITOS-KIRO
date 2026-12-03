# Cada tick del plano: montar la escena cuando cargue, reproducir, mover la cámara y los créditos
execute store result storage gameover:tmp mq.id int 1 run scoreboard players get @s go.id
function gameover:mem/get with storage gameover:tmp mq
execute if score @s go.mt matches -1 run function gameover:roll/try with storage gameover:tmp mc.cur
execute if score @s go.mt matches -1 run return 0
scoreboard players add @s go.mt 1

function gameover:mem/replay

# Cámara: vuelo lento alrededor del jugador del recuerdo, acercándose poco a poco
execute as @e[tag=go.mpiv,tag=go.mine,limit=1] at @s positioned as @e[tag=go.mbody,tag=go.mine,limit=1] run tp @s ~ ~ ~ ~0.35 ~
scoreboard players operation #rx go.tmp = @s go.mt
scoreboard players operation #rx go.tmp *= #2 go.tmp
scoreboard players set #rd go.tmp 750
scoreboard players operation #rd go.tmp -= #rx go.tmp
execute if score #rd go.tmp matches ..429 run scoreboard players set #rd go.tmp 430
scoreboard players set #rh go.tmp 280
scoreboard players operation #rh go.tmp -= @s go.mt
execute if score #rh go.tmp matches ..169 run scoreboard players set #rh go.tmp 170
execute store result storage gameover:tmp rc.d double 0.01 run scoreboard players get #rd go.tmp
execute store result storage gameover:tmp rc.h double 0.01 run scoreboard players get #rh go.tmp
function gameover:roll/cam with storage gameover:tmp rc
execute if score @s go.mt matches 2 run spectate @e[tag=go.mcam,tag=go.mine,limit=1] @s
execute if score @s go.mt matches 7 run spectate
execute if score @s go.mt matches 7 run spectate @e[tag=go.mcam,tag=go.mine,limit=1] @s

# Créditos en una esquina (alterna arriba-izquierda / abajo-derecha)
execute if score @s go.mt matches 3 run function gameover:roll/credit with storage gameover:tmp mc.cur
execute as @e[tag=go.credit,tag=go.mine] run function gameover:roll/credit_tp

function gameover:mem/fx
