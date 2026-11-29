# Círculo rojo + flecha "¡INÚTIL!" sobre el cadáver (estilo miniatura de YouTube)
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run summon minecraft:text_display ~ ~0.3 ~ {Tags:["go.scene","go.ring","go.new"],billboard:"center",see_through:1b,background:0,shadow:1b,text:{text:"◯",color:"red",bold:true},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-1.6f,0f],scale:[14f,14f,14f]}}
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run summon minecraft:text_display ~ ~0.3 ~ {Tags:["go.scene","go.arrow","go.new"],billboard:"center",see_through:1b,background:0,shadow:1b,teleport_duration:2,text:["",{text:"¡INÚTIL!",color:"red",bold:true},{text:"\n↙",color:"red",bold:true}],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[6f,6f,6f]}}
scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] add go.mine
tag @e[tag=go.new] remove go.new
playsound minecraft:block.note_block.bass master @s ~ ~ ~ 1 0.5
