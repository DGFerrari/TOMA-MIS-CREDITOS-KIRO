# Saca el nombre del jugador con un soporte de armadura temporal.
# 1) cabeza de jugador con su perfil   2) respaldo: papel con set_name {selector:"@s"} ya resuelto
summon minecraft:armor_stand ~ ~ ~ {Tags:["go.tmpname"],Marker:1b,Invisible:1b,NoGravity:1b,Silent:1b}
loot replace entity @e[type=minecraft:armor_stand,tag=go.tmpname,limit=1] weapon.mainhand loot gameover:player_head
data modify storage gameover:tmp name set from entity @e[type=minecraft:armor_stand,tag=go.tmpname,limit=1] equipment.mainhand.components."minecraft:profile".name

execute unless data storage gameover:tmp name run item replace entity @e[type=minecraft:armor_stand,tag=go.tmpname,limit=1] weapon.offhand with minecraft:paper
execute unless data storage gameover:tmp name run item modify entity @e[type=minecraft:armor_stand,tag=go.tmpname,limit=1] weapon.offhand {type:"minecraft:set_name",entity:"this",target:"custom_name",name:{selector:"@s"}}
execute unless data storage gameover:tmp name run data modify storage gameover:tmp name set from entity @e[type=minecraft:armor_stand,tag=go.tmpname,limit=1] equipment.offhand.components."minecraft:custom_name".insertion
execute unless data storage gameover:tmp name run data modify storage gameover:tmp name set from entity @e[type=minecraft:armor_stand,tag=go.tmpname,limit=1] equipment.offhand.components."minecraft:custom_name".text

item replace entity @e[type=minecraft:armor_stand,tag=go.tmpname] weapon.mainhand with minecraft:air
item replace entity @e[type=minecraft:armor_stand,tag=go.tmpname] weapon.offhand with minecraft:air
kill @e[type=minecraft:armor_stand,tag=go.tmpname]
execute if data storage gameover:tmp name run function gameover:util/name_save with storage gameover:tmp nid
