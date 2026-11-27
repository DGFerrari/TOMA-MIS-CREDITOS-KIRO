# Fin de la cinemática: volver al punto de reaparición
function gameover:util/tag_mine

spectate
tp @s @e[tag=go.respawn,tag=go.mine,limit=1]

execute if entity @s[tag=go.gm.creative] run gamemode creative @s
execute if entity @s[tag=go.gm.adventure] run gamemode adventure @s
execute unless entity @s[tag=go.gm.creative] unless entity @s[tag=go.gm.adventure] run gamemode survival @s

# Limpiar escena
kill @e[tag=go.mine,type=!minecraft:mannequin]
tp @e[tag=go.mine,type=minecraft:mannequin] ~ -1000 ~
kill @e[tag=go.mine,type=minecraft:mannequin]

tag @s remove go.in_cine
tag @s remove go.gm.creative
tag @s remove go.gm.adventure
scoreboard players reset @s go.timer
scoreboard players reset @s go.deaths
title @s clear
effect clear @s minecraft:darkness

execute at @s run playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.2
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.6 0.4 0.3 40 force @s
