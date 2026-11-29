# Carrusel de logros. Los iconos se deslizan de derecha a izquierda debajo del texto.
# Ritmo: lento al principio, más rápido en medio (sin pasarse) y lento otra vez al final.
execute as @e[tag=go.icon,tag=go.mine] run function gameover:ach/icon_move

execute if score @s go.cw matches 1.. run return run scoreboard players remove @s go.cw 1

execute if score @s go.car > @s go.achn run return run function gameover:cine/observe_start
execute if score @s go.car = @s go.achn run function gameover:ach/car_final
execute if score @s go.car < @s go.achn run function gameover:ach/car_step
scoreboard players add @s go.car 1
