# Ejecutado como un mob cercano (la posición sigue siendo la del jugador).
execute if score #mobn go.tmp matches 8.. run return 0
execute unless data entity @s Health unless entity @s[tag=go.tmpveh] run return 0

# Tipo de entidad: se resuelve {selector:"@s"} en el nombre de un papel; su hover_event lleva el id
item replace entity @e[type=minecraft:armor_stand,tag=go.tmptype,limit=1] weapon.mainhand with minecraft:paper
item modify entity @e[type=minecraft:armor_stand,tag=go.tmptype,limit=1] weapon.mainhand {type:"minecraft:set_name",entity:"this",target:"custom_name",name:{selector:"@s"}}
data remove storage gameover:tmp mob
data modify storage gameover:tmp mob.type set from entity @e[type=minecraft:armor_stand,tag=go.tmptype,limit=1] equipment.mainhand.components."minecraft:custom_name".hover_event.id
execute unless data storage gameover:tmp mob.type run return 0

data modify storage gameover:tmp mob.u set from entity @s UUID
execute store result storage gameover:tmp mob.x int 1 run data get entity @s Pos[0] 100
execute store result storage gameover:tmp mob.y int 1 run data get entity @s Pos[1] 100
execute store result storage gameover:tmp mob.z int 1 run data get entity @s Pos[2] 100
data modify storage gameover:tmp mob.yaw set from entity @s Rotation[0]
data modify storage gameover:tmp mob.pitch set from entity @s Rotation[1]

# Acción: vehículo del jugador / peleando con él / en llamas
execute if entity @s[tag=go.tmpveh] run data modify storage gameover:tmp mob.ride set value 1b
execute store result score #ht go.tmp run data get entity @s HurtTime
execute if entity @s[distance=..4] if score #ht go.tmp matches 1.. run data modify storage gameover:tmp mob.fight set value 1b
execute if entity @s[distance=..4] if score #patk go.tmp matches 1 run data modify storage gameover:tmp mob.fight set value 1b
execute store result score #fi go.tmp run data get entity @s Fire
execute if score #fi go.tmp matches 1.. run data modify storage gameover:tmp mob.fire set value 1b

data modify storage gameover:tmp snap.m append from storage gameover:tmp mob
execute if score #wantnbt go.tmp matches 1 run function gameover:mem/snap_nbt
scoreboard players add #mobn go.tmp 1
