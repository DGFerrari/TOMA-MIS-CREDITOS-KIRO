# Fin de la cinemática: volver al punto de reaparición
function gameover:util/tag_mine

spectate
function gameover:util/load_respawn
scoreboard players reset @s go.respawn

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
scoreboard players reset @s go.kind
scoreboard players reset @s go.bh
scoreboard players reset @s go.shake

# Nueva vida: el contador vuelve a 0
scoreboard players set @s go.life 0
title @s clear
dialog clear @s
tag @s remove go.menu
scoreboard players reset @s go.mt
scoreboard players reset @s go.car
effect clear @s minecraft:darkness
effect clear @s minecraft:nausea
effect clear @s minecraft:blindness

execute at @s run playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.2
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.6 0.4 0.3 40 force @s
