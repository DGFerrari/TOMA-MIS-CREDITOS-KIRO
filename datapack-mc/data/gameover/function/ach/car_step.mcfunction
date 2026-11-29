# Muestra el logro nº go.car del jugador (lista guardada en gameover:ach p<id>.list)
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
