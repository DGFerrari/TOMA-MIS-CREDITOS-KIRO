# Carrusel de logros: cada 2 ticks enseña el siguiente; al acabar, total y menú
execute as @e[tag=go.icon,tag=go.mine,limit=1] at @e[tag=go.cam,tag=go.mine,limit=1] rotated as @e[tag=go.cam,tag=go.mine,limit=1] run tp @s ^ ^ ^1.6

scoreboard players operation #m go.tmp = #t go.tmp
scoreboard players operation #m go.tmp %= #2 go.tmp
execute unless score #m go.tmp matches 0 run return 0

execute if score @s go.car < @s go.achn run function gameover:ach/car_step
execute if score @s go.car = @s go.achn run function gameover:ach/car_final
scoreboard players add @s go.car 1

# 30 ticks con el total en pantalla y se abre el menú
scoreboard players operation #end go.tmp = @s go.achn
scoreboard players add #end go.tmp 15
execute if score @s go.car > #end go.tmp run function gameover:menu/open
