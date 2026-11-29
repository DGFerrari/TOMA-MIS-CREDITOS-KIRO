# Ejecutado como el jugador, en su punto de reaparición
scoreboard players reset @s go.deaths
tag @s add go.in_cine
tag @s remove go.menu
scoreboard players set @s go.timer 0
scoreboard players set @s go.car 0

# ID único para enlazar al jugador con sus entidades de escena (multijugador)
execute unless score @s go.id matches 1.. store result score @s go.id run scoreboard players add #next go.id 1

# Tiempo que ha durado esta vida, contador de muertes y tipo de muerte
scoreboard players add @s go.life 0
scoreboard players operation @s go.lastlife = @s go.life
function gameover:util/resolve_kind
# Victoria (todos los logros): tipo 10 y no cuenta como muerte
execute if score #win go.tmp matches 1 run scoreboard players set @s go.kind 10
execute unless score @s go.kind matches 10 run scoreboard players add @s go.dcount 1
scoreboard players add @s go.dcount 0
scoreboard players set @s go.bh 0
scoreboard players set @s go.shake 0

# Resumen de la muerte (nombre, causa, tiempo, logros) -> storage gameover:ach p<id>
# y reinicio de logros
function gameover:util/ensure_name
function gameover:death/collect

# Guardar el modo de juego para restaurarlo al final
tag @s remove go.gm.adventure
tag @s remove go.gm.creative
execute if entity @s[gamemode=adventure] run tag @s add go.gm.adventure
execute if entity @s[gamemode=creative] run tag @s add go.gm.creative

# Guardar el punto de reaparición (dimensión, posición y rotación) en storage.
# Antes era un marker, pero si la muerte fue en otra dimensión su chunk se descargaba,
# el tp fallaba y el jugador se quedaba en el Nether/End.
function gameover:util/save_respawn

gamemode spectator @s

# Leer dónde murió
data remove storage gameover:tmp death
data modify storage gameover:tmp death.dim set from entity @s LastDeathLocation.dimension
data modify storage gameover:tmp death.x set from entity @s LastDeathLocation.pos[0]
data modify storage gameover:tmp death.y set from entity @s LastDeathLocation.pos[1]
data modify storage gameover:tmp death.z set from entity @s LastDeathLocation.pos[2]

# Muerte en el vacío: subir la escena a una altura donde el cuerpo no desaparezca al instante
execute if score @s go.kind matches 8 if data storage gameover:tmp death.x run function gameover:scene/void_pos

execute if data storage gameover:tmp death.x run function gameover:scene/setup_at_death with storage gameover:tmp death
execute unless data storage gameover:tmp death.x run function gameover:cine/end
