# Ejecutado como un mob cercano (la posición sigue siendo la del jugador).
execute if score #mobn go.tmp matches 6.. run return 0
# Solo seres vivos (tienen Health) o el vehículo del jugador
execute unless data entity @s Health unless entity @s[tag=go.tmpveh] run return 0

# Tipo de entidad: se resuelve {selector:"@s"} en el nombre de un papel; su hover_event lleva el id
item replace entity @e[type=minecraft:armor_stand,tag=go.tmptype,limit=1] weapon.mainhand with minecraft:paper
item modify entity @e[type=minecraft:armor_stand,tag=go.tmptype,limit=1] weapon.mainhand {type:"minecraft:set_name",entity:"this",target:"custom_name",name:{selector:"@s"}}
data remove storage gameover:tmp mob
data modify storage gameover:tmp mob.type set from entity @e[type=minecraft:armor_stand,tag=go.tmptype,limit=1] equipment.mainhand.components."minecraft:custom_name".hover_event.id
execute unless data storage gameover:tmp mob.type run return 0

# Datos del mob (variante, bebé, nombre, equipo...) sin lo que daría problemas al volver a crearlo
data modify storage gameover:tmp mob.nbt set from entity @s
data remove storage gameover:tmp mob.nbt.UUID
data remove storage gameover:tmp mob.nbt.Pos
data remove storage gameover:tmp mob.nbt.Motion
data remove storage gameover:tmp mob.nbt.Rotation
data remove storage gameover:tmp mob.nbt.Brain
data remove storage gameover:tmp mob.nbt.Passengers
data remove storage gameover:tmp mob.nbt.Leash
data remove storage gameover:tmp mob.nbt.leash
data remove storage gameover:tmp mob.nbt.Tags
data remove storage gameover:tmp mob.nbt.HurtTime
data remove storage gameover:tmp mob.nbt.DeathTime
data remove storage gameover:tmp mob.nbt.FallDistance
data remove storage gameover:tmp mob.nbt.fall_distance
data remove storage gameover:tmp mob.nbt.Fire
data remove storage gameover:tmp mob.nbt.AngerTime
data remove storage gameover:tmp mob.nbt.AngryAt
data remove storage gameover:tmp mob.nbt.anger_end_time
data remove storage gameover:tmp mob.nbt.angry_at
data remove storage gameover:tmp mob.nbt.home_pos
data remove storage gameover:tmp mob.nbt.last_hurt_by_mob
data remove storage gameover:tmp mob.nbt.last_hurt_by_player

# Posición relativa al jugador y rotación
execute store result score #ox go.tmp run data get entity @s Pos[0] 100
execute store result score #oy go.tmp run data get entity @s Pos[1] 100
execute store result score #oz go.tmp run data get entity @s Pos[2] 100
scoreboard players operation #ox go.tmp -= #px go.tmp
scoreboard players operation #oy go.tmp -= #py go.tmp
scoreboard players operation #oz go.tmp -= #pz go.tmp
execute store result storage gameover:tmp mob.dx double 0.01 run scoreboard players get #ox go.tmp
execute store result storage gameover:tmp mob.dy double 0.01 run scoreboard players get #oy go.tmp
execute store result storage gameover:tmp mob.dz double 0.01 run scoreboard players get #oz go.tmp
data modify storage gameover:tmp mob.yaw set from entity @s Rotation[0]
data modify storage gameover:tmp mob.pitch set from entity @s Rotation[1]

# Acción del mob
#  ride  = era el vehículo del jugador
#  fight = estaba pegado al jugador y peleando (le acababan de pegar o el jugador estaba atacando)
#  fire  = estaba en llamas
execute if entity @s[tag=go.tmpveh] run data modify storage gameover:tmp mob.ride set value 1b
execute store result score #ht go.tmp run data get entity @s HurtTime
execute if entity @s[distance=..4] if score #ht go.tmp matches 1.. run data modify storage gameover:tmp mob.fight set value 1b
execute if entity @s[distance=..4] if score #patk go.tmp matches 1 run data modify storage gameover:tmp mob.fight set value 1b
execute store result score #fi go.tmp run data get entity @s Fire
execute if score #fi go.tmp matches 1.. run data modify storage gameover:tmp mob.fire set value 1b

data modify storage gameover:tmp e.mem.mobs append from storage gameover:tmp mob
scoreboard players add #mobn go.tmp 1
