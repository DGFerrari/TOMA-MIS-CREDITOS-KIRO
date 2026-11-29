# Saca el nombre del jugador con una cabeza suya puesta en un soporte de armadura temporal
summon minecraft:armor_stand ~ ~ ~ {Tags:["go.tmpname"],Marker:1b,Invisible:1b,NoGravity:1b,Silent:1b}
loot replace entity @e[type=minecraft:armor_stand,tag=go.tmpname,limit=1] weapon.mainhand loot gameover:player_head
data modify storage gameover:tmp name set from entity @e[type=minecraft:armor_stand,tag=go.tmpname,limit=1] equipment.mainhand.components."minecraft:profile".name
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpname] weapon.mainhand with minecraft:air
kill @e[type=minecraft:armor_stand,tag=go.tmpname]
execute if data storage gameover:tmp name run function gameover:util/name_save with storage gameover:tmp nid
