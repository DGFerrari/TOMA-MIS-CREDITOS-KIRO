# Ejecutado como el jugador, en su punto de reaparición
scoreboard players reset @s go.deaths
tag @s add go.in_cine
scoreboard players set @s go.timer 0

# ID único para enlazar al jugador con sus entidades de escena (multijugador)
execute unless score @s go.id matches 1.. store result score @s go.id run scoreboard players add #next go.id 1

# Guardar el modo de juego para restaurarlo al final
tag @s remove go.gm.adventure
tag @s remove go.gm.creative
execute if entity @s[gamemode=adventure] run tag @s add go.gm.adventure
execute if entity @s[gamemode=creative] run tag @s add go.gm.creative

# Marcador en el punto de reaparición (con la rotación del jugador)
summon marker ~ ~ ~ {Tags:["go.scene","go.respawn","go.new"]}
tp @e[tag=go.new,limit=1] @s
scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] remove go.new

gamemode spectator @s

# Leer dónde murió
data remove storage gameover:tmp death
data modify storage gameover:tmp death.dim set from entity @s LastDeathLocation.dimension
data modify storage gameover:tmp death.x set from entity @s LastDeathLocation.pos[0]
data modify storage gameover:tmp death.y set from entity @s LastDeathLocation.pos[1]
data modify storage gameover:tmp death.z set from entity @s LastDeathLocation.pos[2]

execute if data storage gameover:tmp death.x run function gameover:scene/setup_at_death with storage gameover:tmp death
execute unless data storage gameover:tmp death.x run function gameover:cine/end
