# Macro: $(key) $(who) $(time) $(yaw) $(pitch) $(color). En la posición del recuerdo, como el jugador.
# El jugador del recuerdo: mismo sitio, misma dirección, lo que llevaba puesto y en las manos.
summon minecraft:marker ~ ~ ~ {Tags:["go.scene","go.memx","go.mpiv","go.new"]}
summon minecraft:item_display ~ ~1.6 ~-3.6 {Tags:["go.scene","go.memx","go.mcam","go.new"],teleport_duration:2}
summon minecraft:mannequin ~ ~ ~ {Tags:["go.scene","go.memx","go.mbody","go.new"],pose:"standing",immovable:1b,hide_description:1b,NoGravity:1b,Silent:1b,Invulnerable:1b}
$tp @e[tag=go.new,tag=go.mbody,limit=1] ~ ~ ~ $(yaw) $(pitch)
$execute as @e[tag=go.new,tag=go.mpiv,limit=1] run tp @s ~ ~ ~ $(yaw) 0
data modify entity @e[tag=go.new,tag=go.mbody,limit=1] equipment set from storage gameover:tmp mc.cur.eq
$data modify entity @e[tag=go.new,tag=go.mbody,limit=1] profile set value "$(who)"

# Acción del jugador: pose (agachado, nadando, planeando, dormido), fuego, pegando, corriendo
data modify entity @e[tag=go.new,tag=go.mbody,limit=1] pose set from storage gameover:tmp mc.cur.pose
execute if data storage gameover:tmp mc.cur{fire:1b} run data modify entity @e[tag=go.new,tag=go.mbody,limit=1] HasVisualFire set value 1b
execute if data storage gameover:tmp mc.cur{atk:1b} run tag @e[tag=go.new,tag=go.mbody,limit=1] add go.mswing
execute if data storage gameover:tmp mc.cur{sprint:1b} run tag @e[tag=go.new,tag=go.mbody,limit=1] add go.msprint

# Mobs que había alrededor (y su vehículo, si iba montado)
data modify storage gameover:tmp mlist set value []
data modify storage gameover:tmp mlist set from storage gameover:tmp mc.cur.mobs
function gameover:mem/spawn_mobs
execute if data storage gameover:tmp mc.cur{ride:1b} run ride @e[tag=go.new,tag=go.mbody,limit=1] mount @e[tag=go.new,tag=go.mveh,limit=1]

# Rótulo flotante: logro, quién y cuándo
$summon minecraft:text_display ~ ~2.45 ~ {Tags:["go.scene","go.memx","go.mtext","go.new"],billboard:"center",shadow:1b,background:1140850688,text:["",{text:"✦ ",color:"$(color)"},{translate:"$(key)",color:"$(color)",bold:true},{text:" ✦",color:"$(color)"},{text:"\n$(who)  ·  $(time)",color:"gray"}],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.9f,0.9f,0.9f]}}

scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] add go.mine
tag @e[tag=go.new] remove go.new

# Presentación
effect give @s minecraft:night_vision infinite 0 true
title @s times 10 50 15
title @s subtitle {text:"Recuerdo",color:"gray",italic:true}
$title @s title {translate:"$(key)",color:"$(color)",bold:true}
playsound minecraft:block.amethyst_block.resonate master @s ~ ~ ~ 1 1.2
playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 0.6 1.6
scoreboard players set @s go.mt 0
scoreboard players set @s go.mem 0
scoreboard players enable @s go.mem
tellraw @s ["",{text:"   "},{text:"[ VOLVER AL MENÚ ]",color:"light_purple",bold:true,click_event:{action:"run_command",command:"trigger go.mem set 9999"},hover_event:{action:"show_text",value:{text:"Por si el shift no responde",color:"gray"}}}]
