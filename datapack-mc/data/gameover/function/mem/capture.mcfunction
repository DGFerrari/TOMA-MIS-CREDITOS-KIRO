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

# Mobs cercanos y acción del jugador
function gameover:mem/capture_mobs
