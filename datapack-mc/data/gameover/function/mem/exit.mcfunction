# Salir del recuerdo: borrar la escena y volver junto a la cámara de la cinemática
function gameover:mem/clear
execute as @a[tag=go.aud] run spectate
effect clear @a[tag=go.aud] minecraft:night_vision
title @a[tag=go.aud] clear
title @a[tag=go.aud] actionbar ""
effect give @a[tag=go.aud] minecraft:blindness 1 0 true
playsound minecraft:block.portal.travel master @a[tag=go.aud] ~ ~ ~ 0.3 1.8
execute as @a[tag=go.aud] as @a[tag=go.aud] run function gameover:mem/back with storage gameover:tmp mc.back
scoreboard players set @s go.ph 8
scoreboard players set @s go.pt 0
scoreboard players set @s go.mem 0
