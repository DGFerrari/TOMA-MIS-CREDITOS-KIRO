# En el cielo: la inclinación (go.cpi, décimas de grado) baja suave hasta -6º (horizonte con algo de cielo)
scoreboard players set #pg go.tmp -60
scoreboard players operation #e go.tmp = #pg go.tmp
scoreboard players operation #e go.tmp -= @s go.cpi
scoreboard players operation #e go.tmp /= #10 go.tmp
scoreboard players operation @s go.cpi += #e go.tmp
execute store result storage gameover:tmp cam.p double 0.1 run scoreboard players get @s go.cpi
data modify storage gameover:tmp cam.y set from entity @e[tag=go.pivot,tag=go.mine,limit=1] Rotation[0]
function gameover:cine/move_camera_rot with storage gameover:tmp cam
