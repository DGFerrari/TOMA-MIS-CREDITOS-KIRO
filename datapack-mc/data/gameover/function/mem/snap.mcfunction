# Ejecutado como un jugador, en su posición. Foto del momento -> storage gameover:tmp snap
#   p: {x,y,z (centésimas), yaw, pitch, a:{pose,fire,atk,sprint,ride}}
#   m: [{u (UUID), type, x,y,z, yaw, pitch, fight, fire, ride}]  (hasta 8 seres vivos en 10 bloques + vehículo)
# Con #wantnbt 1 guarda además los datos completos de cada mob en gameover:tmp snapnbt [{u,nbt}]
data modify storage gameover:tmp snap set value {p:{},m:[]}
data modify storage gameover:tmp snapnbt set value []
execute store result storage gameover:tmp snap.p.x int 1 run data get entity @s Pos[0] 100
execute store result storage gameover:tmp snap.p.y int 1 run data get entity @s Pos[1] 100
execute store result storage gameover:tmp snap.p.z int 1 run data get entity @s Pos[2] 100
data modify storage gameover:tmp snap.p.yaw set from entity @s Rotation[0]
data modify storage gameover:tmp snap.p.pitch set from entity @s Rotation[1]

execute on vehicle run tag @s add go.tmpveh
function gameover:mem/act/player
data modify storage gameover:tmp snap.p.a set from storage gameover:tmp pa

scoreboard players set #mobn go.tmp 0
summon minecraft:armor_stand ~ ~ ~ {Tags:["go.tmptype"],Marker:1b,Invisible:1b,NoGravity:1b,Silent:1b}
execute as @e[type=!minecraft:player,tag=!go.scene,tag=!go.tmptype,distance=..10,sort=nearest] run function gameover:mem/snap_mob
item replace entity @e[type=minecraft:armor_stand,tag=go.tmptype] weapon.mainhand with minecraft:air
kill @e[type=minecraft:armor_stand,tag=go.tmptype]
tag @e[tag=go.tmpveh] remove go.tmpveh
