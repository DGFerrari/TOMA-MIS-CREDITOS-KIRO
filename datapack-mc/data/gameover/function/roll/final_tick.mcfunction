# Esperar a que cargue la escena de victoria, engancharse a su cámara y celebrar
execute if score @s go.mt matches -1 if entity @e[tag=go.cam,tag=go.mine] run function gameover:roll/final_ready
execute if score @s go.mt matches -1 run return 0
scoreboard players add @s go.mt 1
execute if score @s go.mt matches 6 run spectate
execute if score @s go.mt matches 6 run spectate @e[tag=go.cam,tag=go.mine,limit=1] @s

scoreboard players operation #mm go.tmp = @s go.mt
scoreboard players operation #mm go.tmp %= #20 go.tmp
execute if score #mm go.tmp matches 0 run swing @e[tag=go.body,tag=go.mine] mainhand whack 8t
execute if score #mm go.tmp matches 10 run swing @e[tag=go.partner,tag=go.mine] offhand whack 8t
scoreboard players operation #mm go.tmp = @s go.mt
scoreboard players operation #mm go.tmp %= #12 go.tmp
execute if score #mm go.tmp matches 0 run function gameover:cine/sky_fw
scoreboard players operation #mm go.tmp = @s go.mt
scoreboard players operation #mm go.tmp %= #200 go.tmp
execute if score #mm go.tmp matches 0 run function gameover:roll/time_title
