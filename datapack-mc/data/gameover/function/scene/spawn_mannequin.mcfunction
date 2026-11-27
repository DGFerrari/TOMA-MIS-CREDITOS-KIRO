# Ejecutado como el jugador, en la posición del cuerpo.
# Deja la entidad con la etiqueta go.new (el llamador la retira).
summon mannequin ~ ~ ~ {Tags:["go.scene","go.new"],pose:"standing",immovable:1b,hide_description:1b,NoGravity:1b,Silent:1b,Rotation:[180f,0f]}
execute as @e[tag=go.new,type=minecraft:mannequin,limit=1] at @s run tp @s ~ ~ ~ 180 0

# Copiar la skin del jugador: cabeza con su perfil -> campo profile del mannequin
loot replace entity @e[tag=go.new,type=minecraft:mannequin,limit=1] weapon.mainhand loot gameover:player_head
data modify entity @e[tag=go.new,type=minecraft:mannequin,limit=1] profile set from entity @e[tag=go.new,type=minecraft:mannequin,limit=1] equipment.mainhand.components."minecraft:profile"
item replace entity @e[tag=go.new,type=minecraft:mannequin,limit=1] weapon.mainhand with minecraft:air

# Que no se queme si murió en lava/fuego
effect give @e[tag=go.new,type=minecraft:mannequin,limit=1] minecraft:fire_resistance infinite 0 true
effect give @e[tag=go.new,type=minecraft:mannequin,limit=1] minecraft:water_breathing infinite 0 true

scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] add go.mine
