# Fin del carrusel: total de logros y pausa de 2 s antes del menú
kill @e[tag=go.icon,tag=go.mine]
scoreboard players set @s go.cw 50
function gameover:death/load
title @a[tag=go.aud] times 5 30 10
title @a[tag=go.aud] actionbar ""
execute unless score @s go.kind matches 10 run title @a[tag=go.aud] subtitle {text:"logros perdidos",color:"gray",italic:true}
execute if score @s go.kind matches 10 run title @a[tag=go.aud] subtitle {text:"¡TODOS LOS LOGROS DEL JUEGO!",color:"yellow",bold:true}
function gameover:ach/car_final_m with storage gameover:tmp sum
execute if score @s go.achn matches 1.. run playsound minecraft:ui.toast.challenge_complete master @a[tag=go.aud] ~ ~ ~ 0.8 1
execute if score @s go.achn matches 0 run playsound minecraft:entity.villager.no master @a[tag=go.aud] ~ ~ ~ 1 0.8
