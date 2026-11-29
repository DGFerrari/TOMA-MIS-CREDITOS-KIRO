# Ejecutado como el jugador, en la posición del cuerpo.
# Deja la entidad con la etiqueta go.new (el llamador la retira).
summon mannequin ~ ~ ~ {Tags:["go.scene","go.new"],pose:"standing",immovable:1b,hide_description:1b,NoGravity:1b,Silent:1b,Rotation:[180f,0f]}
execute as @e[tag=go.new,type=minecraft:mannequin,limit=1] at @s run tp @s ~ ~ ~ 180 0

# Skin del jugador.
# Antes se copiaba el perfil completo de la cabeza; en un mundo local ese perfil suele llegar
# SIN texturas y el mannequin acaba con una skin por defecto (Alex/Steve/Noor...).
# Ahora solo se copia el NOMBRE: el perfil queda "pendiente" y el juego lo resuelve
# contra los servidores de Mojang, trayendo la skin real del jugador.
#
# Si aun así sale otra skin (p. ej. cuenta no premium), fuerza un nombre de skin con:
#   /data modify storage gameover:config skin set value "NombreDeLaSkin"
# y para volver al automático:
#   /data remove storage gameover:config skin
execute if data storage gameover:config skin run data modify entity @e[tag=go.new,type=minecraft:mannequin,limit=1] profile set from storage gameover:config skin
execute unless data storage gameover:config skin run function gameover:scene/copy_skin

# Que no se queme si murió en lava/fuego ni se ahogue
effect give @e[tag=go.new,type=minecraft:mannequin,limit=1] minecraft:fire_resistance infinite 0 true
effect give @e[tag=go.new,type=minecraft:mannequin,limit=1] minecraft:water_breathing infinite 0 true

scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] add go.mine
