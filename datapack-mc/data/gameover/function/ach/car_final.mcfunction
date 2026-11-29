# Fin del carrusel: total de logros perdidos
kill @e[tag=go.icon,tag=go.mine]
function gameover:death/load
title @s times 5 30 10
function gameover:ach/car_final_m with storage gameover:tmp sum
execute if score @s go.achn matches 1.. run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.8 1
execute if score @s go.achn matches 0 run playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 0.8
