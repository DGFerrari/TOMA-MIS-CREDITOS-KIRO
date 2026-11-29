# Salir del recuerdo: borrar la escena y volver junto a la cámara de la cinemática
# Al vacío antes de borrar: así los mobs y vehículos del recuerdo no sueltan objetos
tp @e[tag=go.memx,tag=go.mine] ~ -1000 ~
kill @e[tag=go.memx,tag=go.mine]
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
