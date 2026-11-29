# Fin del carrusel: total de logros y pausa de 2 s antes del menú
kill @e[tag=go.icon,tag=go.mine]
scoreboard players set @s go.cw 50
function gameover:death/load
title @s times 5 30 10
title @s actionbar ""
execute unless score @s go.kind matches 10 run title @s subtitle {text:"logros perdidos",color:"gray",italic:true}
execute if score @s go.kind matches 10 run title @s subtitle {text:"¡TODOS LOS LOGROS DEL JUEGO!",color:"yellow",bold:true}
function gameover:ach/car_final_m with storage gameover:tmp sum
execute if score @s go.achn matches 1.. run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.8 1
execute if score @s go.achn matches 0 run playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 0.8
