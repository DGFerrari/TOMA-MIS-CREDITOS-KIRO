# Muestra el logro nº go.car (lista guardada en gameover:ach p<id>.list)

# Espera hasta el siguiente: 14 ticks en los extremos, 1 menos por cada paso hacia el centro (mín. 4)
scoreboard players operation #da go.tmp = @s go.car
scoreboard players operation #db go.tmp = @s go.achn
scoreboard players remove #db go.tmp 1
scoreboard players operation #db go.tmp -= @s go.car
scoreboard players operation #da go.tmp < #db go.tmp
scoreboard players set #dl go.tmp 14
scoreboard players operation #dl go.tmp -= #da go.tmp
execute if score #dl go.tmp matches ..4 run scoreboard players set #dl go.tmp 4
scoreboard players operation @s go.cw = #dl go.tmp

# Los iconos anteriores se encogen un poco y se desplazan a la izquierda.
# Se borran solos cuando ya han salido de la pantalla (ach/icon_move), no antes.
execute as @e[tag=go.icon,tag=go.mine] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{left_rotation:[0f,1f,0f,0f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0.4f,0.4f,0.4f]}}
scoreboard players add @e[tag=go.icon,tag=go.mine] go.tx 65

data remove storage gameover:tmp ci
execute store result storage gameover:tmp ci.id int 1 run scoreboard players get @s go.id
execute store result storage gameover:tmp ci.i int 1 run scoreboard players get @s go.car
scoreboard players operation #n go.tmp = @s go.car
scoreboard players add #n go.tmp 1
execute store result storage gameover:tmp ci.n int 1 run scoreboard players get #n go.tmp
execute store result storage gameover:tmp ci.total int 1 run scoreboard players get @s go.achn

# Tono que sube según avanza: 0.5 -> 2.0
scoreboard players operation #p go.tmp = #n go.tmp
scoreboard players operation #p go.tmp *= #150 go.tmp
scoreboard players operation #p go.tmp /= @s go.achn
scoreboard players add #p go.tmp 50
execute store result storage gameover:tmp ci.pitch double 0.01 run scoreboard players get #p go.tmp

function gameover:ach/car_load with storage gameover:tmp ci
execute if data storage gameover:tmp ci.key run function gameover:ach/car_show with storage gameover:tmp ci
