# Ejecutado como el jugador que consigue el logro, en su posición.
# Guarda en e.mem.mobs hasta 6 seres vivos cercanos (10 bloques) y el vehículo en el que vaya.
data modify storage gameover:tmp e.mem.mobs set value []
scoreboard players set #mobn go.tmp 0
execute store result score #px go.tmp run data get entity @s Pos[0] 100
execute store result score #py go.tmp run data get entity @s Pos[1] 100
execute store result score #pz go.tmp run data get entity @s Pos[2] 100

# ¿Estaba pegando? (ha hecho daño en los últimos 3 s)
scoreboard players set #patk go.tmp 0
scoreboard players set #age go.tmp 99999
execute if score @s go.atk matches -2147483648.. run scoreboard players operation #age go.tmp = #now go.tmp
execute if score @s go.atk matches -2147483648.. run scoreboard players operation #age go.tmp -= @s go.atk
execute if score #age go.tmp matches ..60 run scoreboard players set #patk go.tmp 1

execute on vehicle run tag @s add go.tmpveh
# Qué estaba haciendo el jugador (usa #patk y el vehículo marcado)
function gameover:mem/act/player
summon minecraft:armor_stand ~ ~ ~ {Tags:["go.tmptype"],Marker:1b,Invisible:1b,NoGravity:1b,Silent:1b}
execute as @e[type=!minecraft:player,tag=!go.scene,tag=!go.tmptype,distance=..10,sort=nearest] run function gameover:mem/capture_mob
item replace entity @e[type=minecraft:armor_stand,tag=go.tmptype] weapon.mainhand with minecraft:air
kill @e[type=minecraft:armor_stand,tag=go.tmptype]
tag @e[tag=go.tmpveh] remove go.tmpveh
