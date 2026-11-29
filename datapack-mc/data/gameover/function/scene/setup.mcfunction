# Ejecutado como el jugador, en el centro del bloque donde murió
# Primero llevamos al jugador allí para que los chunks estén cargados
tp @s ~ ~1.6 ~-4.5 0 15

# Pivote: gira sobre sí mismo y marca el ángulo de la órbita de la cámara
summon marker ~ ~ ~ {Tags:["go.scene","go.pivot","go.new"],Rotation:[0f,0f]}
# Foco: punto que la cámara sigue y mira (va pegado al cuerpo aunque este se mueva)
summon marker ~ ~ ~ {Tags:["go.scene","go.focus","go.new"]}

# Cámara: item_display invisible con interpolación de teletransporte (movimiento suave)
summon item_display ~ ~1.6 ~-4.5 {Tags:["go.scene","go.cam","go.new"],teleport_duration:2,Rotation:[0f,15f]}

scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] remove go.new

# Cuerpo del jugador (mannequin con su skin)
function gameover:scene/spawn_mannequin
tag @e[tag=go.new] add go.body
tag @e[tag=go.new] remove go.new

# Marcar solo las entidades de este jugador y preparar la pose inicial según el tipo de muerte
function gameover:util/tag_mine
execute if score @s go.kind matches 1 run function gameover:cine/kind/fall_init
execute if score @s go.kind matches 10 run function gameover:win/init
