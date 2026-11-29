# La cámara se detiene en el cielo: preparar carrusel de logros y botón de reaparecer
scoreboard players set @s go.respawn 0
scoreboard players enable @s go.respawn
scoreboard players set @s go.car 0
scoreboard players add @s go.achn 0
playsound minecraft:block.amethyst_block.resonate master @s ~ ~ ~ 1 0.6
function gameover:cine/mark_spawn

# Icono del logro: item flotante delante de la cámara
execute if score @s go.achn matches 1.. at @e[tag=go.cam,tag=go.mine,limit=1] run summon minecraft:item_display ~ ~ ~ {Tags:["go.scene","go.icon","go.new"],billboard:"center",teleport_duration:2,item:{id:"minecraft:barrier",count:1},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.7f,0.7f,0.7f]}}
scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] add go.mine
tag @e[tag=go.new] remove go.new
