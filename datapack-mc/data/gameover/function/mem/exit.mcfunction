# Salir del recuerdo: borrar la escena y volver junto a la cámara de la cinemática
function gameover:mem/clear
spectate
effect clear @s minecraft:night_vision
title @s clear
title @s actionbar ""
effect give @s minecraft:blindness 1 0 true
playsound minecraft:block.portal.travel master @s ~ ~ ~ 0.3 1.8
function gameover:mem/back with storage gameover:tmp mc.back
scoreboard players set @s go.ph 8
scoreboard players set @s go.pt 0
scoreboard players set @s go.mem 0
