# Macro: $(key) $(who) $(time) $(color). Recuerdo pedido desde el menú: escena + presentación.
function gameover:mem/build with storage gameover:tmp mc.cur

# Rótulo flotante sobre el jugador del recuerdo: logro, quién y cuándo
$summon minecraft:text_display ~ ~2.45 ~ {Tags:["go.scene","go.memx","go.mtext","go.new"],billboard:"center",shadow:1b,background:1140850688,teleport_duration:2,text:["",{text:"✦ ",color:"$(color)"},{translate:"$(key)",color:"$(color)",bold:true},{text:" ✦",color:"$(color)"},{text:"\n$(who)  ·  $(time)",color:"gray"}],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.9f,0.9f,0.9f]}}
scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] add go.mine
tag @e[tag=go.new] remove go.new

effect give @a[tag=go.aud] minecraft:night_vision infinite 0 true
title @a[tag=go.aud] times 10 50 15
title @a[tag=go.aud] subtitle {text:"Recuerdo",color:"gray",italic:true}
$title @a[tag=go.aud] title {translate:"$(key)",color:"$(color)",bold:true}
playsound minecraft:block.amethyst_block.resonate master @a[tag=go.aud] ~ ~ ~ 1 1.2
playsound minecraft:block.beacon.power_select master @a[tag=go.aud] ~ ~ ~ 0.6 1.6
scoreboard players set @s go.mt 0
scoreboard players set @s go.mem 0
scoreboard players enable @s go.mem
tellraw @a[tag=go.aud] ["",{text:"   "},{text:"[ VOLVER AL MENÚ ]",color:"light_purple",bold:true,click_event:{action:"run_command",command:"trigger go.mem set 9999"},hover_event:{action:"show_text",value:{text:"Por si el shift no responde",color:"gray"}}}]
