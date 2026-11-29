# Ejecutado como el jugador. Copia su nombre (vía cabeza de jugador) al perfil del mannequin go.new
loot replace entity @e[tag=go.new,type=minecraft:mannequin,limit=1] weapon.mainhand loot gameover:player_head
data modify entity @e[tag=go.new,type=minecraft:mannequin,limit=1] profile set from entity @e[tag=go.new,type=minecraft:mannequin,limit=1] equipment.mainhand.components."minecraft:profile".name
item replace entity @e[tag=go.new,type=minecraft:mannequin,limit=1] weapon.mainhand with minecraft:air
