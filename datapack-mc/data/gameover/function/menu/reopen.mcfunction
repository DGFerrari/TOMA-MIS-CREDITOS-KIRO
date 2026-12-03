# Abre (o vuelve a abrir tras un recuerdo) el menú final
tag @s add go.menu
scoreboard players set @s go.mt 0
scoreboard players set @s go.pt 0
scoreboard players set @s go.ph 6
scoreboard players set @s go.respawn 0
scoreboard players enable @s go.respawn
scoreboard players set @s go.mem 0
scoreboard players enable @s go.mem
title @a[tag=go.aud] clear
title @a[tag=go.aud] actionbar ""
function gameover:death/load
function gameover:menu/show with storage gameover:tmp sum
playsound minecraft:block.amethyst_block.chime master @a[tag=go.aud] ~ ~ ~ 1 0.8
