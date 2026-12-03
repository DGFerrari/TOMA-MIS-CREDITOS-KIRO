# Macro: $(key) $(who) $(time) $(color). Texto de créditos pegado a la cámara, en una esquina.
scoreboard players operation #side go.tmp = #ri go.tmp
scoreboard players operation #side go.tmp %= #2 go.tmp
$execute if score #side go.tmp matches 0 at @e[tag=go.mcam,tag=go.mine,limit=1] run summon minecraft:text_display ~ ~ ~ {Tags:["go.scene","go.memx","go.credit","go.cl","go.new"],billboard:"center",see_through:1b,shadow:1b,background:0,teleport_duration:2,brightness:{sky:15,block:15},alignment:"left",line_width:400,text:["",{translate:"$(key)",color:"$(color)",bold:true},{text:"\n$(who)",color:"white"},{text:"   $(time)",color:"gray"}],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.55f,0.55f,0.55f]}}
$execute if score #side go.tmp matches 1 at @e[tag=go.mcam,tag=go.mine,limit=1] run summon minecraft:text_display ~ ~ ~ {Tags:["go.scene","go.memx","go.credit","go.cr","go.new"],billboard:"center",see_through:1b,shadow:1b,background:0,teleport_duration:2,brightness:{sky:15,block:15},alignment:"right",line_width:400,text:["",{translate:"$(key)",color:"$(color)",bold:true},{text:"\n$(who)",color:"white"},{text:"   $(time)",color:"gray"}],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.55f,0.55f,0.55f]}}
scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] add go.mine
tag @e[tag=go.new] remove go.new
