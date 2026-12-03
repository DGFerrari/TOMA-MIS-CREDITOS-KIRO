# Círculo rojo + flecha "¡INÚTIL!" sobre el cadáver (estilo miniatura de YouTube)
execute at @e[tag=go.focus,tag=go.mine,limit=1] run summon minecraft:text_display ~ ~0.3 ~ {Tags:["go.scene","go.ring","go.new"],billboard:"center",see_through:1b,background:0,shadow:1b,view_range:4f,brightness:{sky:15,block:15},text:{text:"◯",color:"red",bold:true},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,-1.4f,0f],scale:[12f,12f,12f]}}
execute at @e[tag=go.focus,tag=go.mine,limit=1] run summon minecraft:text_display ~ ~0.3 ~ {Tags:["go.scene","go.arrow","go.new"],billboard:"center",see_through:1b,background:0,shadow:1b,view_range:4f,brightness:{sky:15,block:15},teleport_duration:2,text:["",{text:"¡INÚTIL!",color:"red",bold:true},{text:"\n↙",color:"red",bold:true}],transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[8f,8f,8f]}}
scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] add go.mine
tag @e[tag=go.new] remove go.new
playsound minecraft:block.note_block.bass master @a[tag=go.aud] ~ ~ ~ 1 0.5
playsound minecraft:block.note_block.didgeridoo master @a[tag=go.aud] ~ ~ ~ 1 0.5
