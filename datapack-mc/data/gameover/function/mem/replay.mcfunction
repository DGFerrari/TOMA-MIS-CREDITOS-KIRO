# Ejecutado como el jugador cada tick con el recuerdo montado: reproduce los fotogramas en bucle.
# Cada fotograma dura 20 ticks y se interpola; al final se queda 2.5 s quieto y vuelve a empezar.
execute unless data storage gameover:tmp mc.cur.frames[0] run return 0
execute store result score #nf go.tmp run data get storage gameover:tmp mc.cur.frames
scoreboard players operation #last go.tmp = #nf go.tmp
scoreboard players remove #last go.tmp 1
scoreboard players operation #ml go.tmp = #last go.tmp
scoreboard players operation #ml go.tmp *= #20 go.tmp
scoreboard players add #ml go.tmp 50
scoreboard players add @s go.mf 1
execute if score @s go.mf > #ml go.tmp run scoreboard players set @s go.mf 0

scoreboard players operation #F go.tmp = @s go.mf
scoreboard players operation #F go.tmp /= #20 go.tmp
scoreboard players operation #f go.tmp = @s go.mf
scoreboard players operation #f go.tmp %= #20 go.tmp
execute if score #F go.tmp >= #last go.tmp run scoreboard players set #f go.tmp 0
execute if score #F go.tmp > #last go.tmp run scoreboard players operation #F go.tmp = #last go.tmp
scoreboard players operation #F1 go.tmp = #F go.tmp
scoreboard players add #F1 go.tmp 1
execute if score #F1 go.tmp > #last go.tmp run scoreboard players operation #F1 go.tmp = #last go.tmp
execute store result storage gameover:tmp rp.F int 1 run scoreboard players get #F go.tmp
execute store result storage gameover:tmp rp.F1 int 1 run scoreboard players get #F1 go.tmp
function gameover:mem/rp_frames with storage gameover:tmp rp

# Jugador del recuerdo (si iba montado, lo mueve su vehículo)
data modify storage gameover:tmp A set from storage gameover:tmp FA.p
data modify storage gameover:tmp B set from storage gameover:tmp FB.p
function gameover:mem/lerp
execute unless data storage gameover:tmp mc.cur{ride:1b} as @e[tag=go.mbody,tag=go.mine,limit=1] run function gameover:mem/lerp_tp with storage gameover:tmp L
execute if score #f go.tmp matches 0 run data modify entity @e[tag=go.mbody,tag=go.mine,limit=1] pose set from storage gameover:tmp FA.p.a.pose

# Mobs
execute as @e[tag=go.mact,tag=go.mine] run function gameover:mem/rp_actor
execute if data storage gameover:tmp mc.cur{ride:1b} run ride @e[tag=go.mbody,tag=go.mine,limit=1] mount @e[tag=go.mveh,tag=go.mine,limit=1]
