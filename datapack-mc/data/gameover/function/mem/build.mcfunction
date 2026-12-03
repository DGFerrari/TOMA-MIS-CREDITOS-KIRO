# Macro: $(who) $(yaw) $(pitch) $(key) $(time) $(color). En la posición del recuerdo, como el jugador.
# Monta la escena (sin textos de presentación): foto de bloques, jugador del recuerdo y mobs.

# Foto de los bloques (si sigue en memoria: se pierde al reiniciar el mundo/servidor)
execute store result storage gameover:tmp mc.cur.ph.pid int 1 run scoreboard players get @s go.id
data modify storage gameover:tmp mc.cur.ph.dim set from storage gameover:tmp mc.cur.dim
execute if data storage gameover:tmp mc.cur.ph.name run function gameover:mem/photo/show with storage gameover:tmp mc.cur.ph

summon minecraft:marker ~ ~ ~ {Tags:["go.scene","go.memx","go.mpiv","go.new"]}
summon minecraft:item_display ~ ~1.6 ~-3.6 {Tags:["go.scene","go.memx","go.mcam","go.new"],teleport_duration:2}
summon minecraft:mannequin ~ ~ ~ {Tags:["go.scene","go.memx","go.mbody","go.new"],pose:"standing",immovable:1b,hide_description:1b,NoGravity:1b,Silent:1b,Invulnerable:1b}
$tp @e[tag=go.new,tag=go.mbody,limit=1] ~ ~ ~ $(yaw) $(pitch)
$execute as @e[tag=go.new,tag=go.mpiv,limit=1] run tp @s ~ ~ ~ $(yaw) 0
data modify entity @e[tag=go.new,tag=go.mbody,limit=1] equipment set from storage gameover:tmp mc.cur.eq
$data modify entity @e[tag=go.new,tag=go.mbody,limit=1] profile set value "$(who)"

# Acción del jugador: pose, fuego, pegando, corriendo
data modify entity @e[tag=go.new,tag=go.mbody,limit=1] pose set from storage gameover:tmp mc.cur.pose
execute if data storage gameover:tmp mc.cur{fire:1b} run data modify entity @e[tag=go.new,tag=go.mbody,limit=1] HasVisualFire set value 1b
execute if data storage gameover:tmp mc.cur{atk:1b} run tag @e[tag=go.new,tag=go.mbody,limit=1] add go.mswing
execute if data storage gameover:tmp mc.cur{sprint:1b} run tag @e[tag=go.new,tag=go.mbody,limit=1] add go.msprint

# Mobs: recuerdos nuevos con fotogramas (actores) o antiguos (foto fija)
scoreboard players set #ai go.tmp 0
data modify storage gameover:tmp alist set value []
data modify storage gameover:tmp alist set from storage gameover:tmp mc.cur.actors
execute if data storage gameover:tmp mc.cur.actors run function gameover:mem/spawn_actors
data modify storage gameover:tmp mlist set value []
execute unless data storage gameover:tmp mc.cur.actors run data modify storage gameover:tmp mlist set from storage gameover:tmp mc.cur.mobs
function gameover:mem/spawn_mobs
execute if data storage gameover:tmp mc.cur{ride:1b} run ride @e[tag=go.new,tag=go.mbody,limit=1] mount @e[tag=go.new,tag=go.mveh,limit=1]

scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] add go.mine
tag @e[tag=go.new] remove go.new
scoreboard players set @s go.mf 0
