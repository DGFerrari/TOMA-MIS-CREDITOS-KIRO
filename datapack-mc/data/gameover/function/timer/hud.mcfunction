# Ejecutado como el jugador: actualiza su línea del scoreboard lateral
#   [cabeza] Nombre      hh:mm:ss ☠N
scoreboard players add @s go.life 0
scoreboard players add @s go.dcount 0
function gameover:util/ensure_name

data remove storage gameover:tmp hud
data modify storage gameover:tmp hud.name set value "?"
data modify storage gameover:tmp hud.name set from storage gameover:tmp name

scoreboard players operation #ticks go.tmp = @s go.life
function gameover:timer/format
data modify storage gameover:tmp hud.life set from storage gameover:tmp fmt.str
execute store result storage gameover:tmp hud.deaths int 1 run scoreboard players get @s go.dcount

# Orden fijo por ID (el número no se ve, se muestra el texto)
scoreboard players set #pos go.tmp 1000
scoreboard players operation #pos go.tmp -= @s go.id
execute store result storage gameover:tmp hud.pos int 1 run scoreboard players get #pos go.tmp

function gameover:timer/show_hud with storage gameover:tmp hud
