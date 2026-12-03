# Ejecutado como el jugador que consigue el logro, en su posición.
# Guarda en gameover:tmp e.mem: dimensión, posición, rotación y lo que lleva puesto/en las manos.
data modify storage gameover:tmp e.mem set value {}
data modify storage gameover:tmp e.mem.dim set from entity @s Dimension
data modify storage gameover:tmp e.mem.x set from entity @s Pos[0]
data modify storage gameover:tmp e.mem.y set from entity @s Pos[1]
data modify storage gameover:tmp e.mem.z set from entity @s Pos[2]
execute store result storage gameover:tmp e.mem.xi int 1 run data get entity @s Pos[0]
execute store result storage gameover:tmp e.mem.yi int 1 run data get entity @s Pos[1]
execute store result storage gameover:tmp e.mem.zi int 1 run data get entity @s Pos[2]
data modify storage gameover:tmp e.mem.yaw set from entity @s Rotation[0]
data modify storage gameover:tmp e.mem.pitch set from entity @s Rotation[1]

# Equipo: se copia a un soporte de armadura temporal y de ahí se lee
summon minecraft:armor_stand ~ ~ ~ {Tags:["go.tmpeq"],Marker:1b,Invisible:1b,NoGravity:1b,Silent:1b}
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq,limit=1] weapon.mainhand from entity @s weapon.mainhand
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq,limit=1] weapon.offhand from entity @s weapon.offhand
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq,limit=1] armor.head from entity @s armor.head
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq,limit=1] armor.chest from entity @s armor.chest
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq,limit=1] armor.legs from entity @s armor.legs
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq,limit=1] armor.feet from entity @s armor.feet
data modify storage gameover:tmp e.mem.eq set value {}
data modify storage gameover:tmp e.mem.eq set from entity @e[type=minecraft:armor_stand,tag=go.tmpeq,limit=1] equipment
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq] weapon.mainhand with minecraft:air
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq] weapon.offhand with minecraft:air
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq] armor.head with minecraft:air
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq] armor.chest with minecraft:air
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq] armor.legs with minecraft:air
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpeq] armor.feet with minecraft:air
kill @e[type=minecraft:armor_stand,tag=go.tmpeq]

# Foto del instante (con datos completos de los mobs) y acción del jugador
scoreboard players set #wantnbt go.tmp 1
function gameover:mem/snap
scoreboard players set #wantnbt go.tmp 0
data modify storage gameover:tmp e.mem.pose set from storage gameover:tmp pa.pose
data modify storage gameover:tmp e.mem.fire set from storage gameover:tmp pa.fire
data modify storage gameover:tmp e.mem.atk set from storage gameover:tmp pa.atk
data modify storage gameover:tmp e.mem.sprint set from storage gameover:tmp pa.sprint
data modify storage gameover:tmp e.mem.ride set from storage gameover:tmp pa.ride

# Fotogramas: los últimos 5 s (1 por segundo) + este instante
data modify storage gameover:tmp e.mem.frames set value []
execute store result storage gameover:tmp hid.id int 1 run scoreboard players get @s go.id
function gameover:mem/hist_copy with storage gameover:tmp hid
data modify storage gameover:tmp e.mem.frames append from storage gameover:tmp snap

# Actores: cada mob distinto que aparece en algún fotograma (máx. 10)
function gameover:mem/actors_build

# Foto de los bloques de alrededor (9x9x9)
function gameover:mem/photo/capture
