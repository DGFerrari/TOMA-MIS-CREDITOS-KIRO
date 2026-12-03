# Inicio del Staff Roll (fase 9, primer tick). Ejecutado como el jugador, en la escena de victoria.
# Música: la pone roll/music en trozos de 2.5 s (ver roll/tick)
stopsound @a[tag=go.aud] music
tag @s remove go.rskip
effect give @a[tag=go.aud] minecraft:night_vision infinite 0 true
title @a[tag=go.aud] times 20 80 20
title @a[tag=go.aud] subtitle {text:"126 / 126 logros",color:"yellow"}
title @a[tag=go.aud] title {text:"★ STAFF ROLL ★",color:"gold",bold:true}
scoreboard players set @s go.skip 0
scoreboard players enable @s go.skip
tellraw @a[tag=go.aud] ["",{text:"   "},{text:"[ SALTAR STAFF ROLL ]",color:"gray",bold:true,click_event:{action:"run_command",command:"trigger go.skip"},hover_event:{action:"show_text",value:{text:"Ir directamente al final",color:"gray"}}}]

# Punto de vuelta: donde está ahora (la cámara de la escena de victoria)
data remove storage gameover:tmp mset
data modify storage gameover:tmp mset.back.dim set from entity @s Dimension
data modify storage gameover:tmp mset.back.x set from entity @s Pos[0]
data modify storage gameover:tmp mset.back.y set from entity @s Pos[1]
data modify storage gameover:tmp mset.back.z set from entity @s Pos[2]
execute store result storage gameover:tmp mq.id int 1 run scoreboard players get @s go.id
function gameover:mem/save with storage gameover:tmp mq

# Planos: los logros con recuerdo, en orden, repartidos para que quepan en la canción
# Canción: 4140 ticks. Los últimos 400 son el plano final con el tiempo total.
function gameover:death/load
data modify storage gameover:tmp rsrc set value []
data modify storage gameover:tmp rsrc set from storage gameover:tmp sum.list
data modify storage gameover:tmp rall set value []
function gameover:roll/filter
execute store result score #rm go.tmp run data get storage gameover:tmp rall

# Duración de cada plano: 3740 / nº de recuerdos, entre 7.5 y 20 s, y múltiplo de 50 ticks
# (así cada cambio de plano, que puede cambiar de dimensión, coincide con un trozo nuevo de la canción)
scoreboard players set @s go.rl 400
execute if score #rm go.tmp matches 1.. run scoreboard players operation @s go.rl = #3740 go.tmp
execute if score #rm go.tmp matches 1.. run scoreboard players operation @s go.rl /= #rm go.tmp
scoreboard players operation @s go.rl /= #50 go.tmp
scoreboard players operation @s go.rl *= #50 go.tmp
execute if score @s go.rl matches ..149 run scoreboard players set @s go.rl 150
execute if score @s go.rl matches 401.. run scoreboard players set @s go.rl 400
scoreboard players operation @s go.rn = #3740 go.tmp
scoreboard players operation @s go.rn /= @s go.rl
execute if score @s go.rn > #rm go.tmp run scoreboard players operation @s go.rn = #rm go.tmp

# Elegir go.rn de los #rm repartidos de forma uniforme
data modify storage gameover:tmp rsel set value []
scoreboard players set #racc go.tmp 0
scoreboard players operation #rnn go.tmp = @s go.rn
function gameover:roll/pick
execute store result storage gameover:tmp rq.id int 1 run scoreboard players get @s go.id
function gameover:roll/save with storage gameover:tmp rq
