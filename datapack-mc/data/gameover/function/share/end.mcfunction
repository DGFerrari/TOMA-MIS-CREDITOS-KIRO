# Fin de la cinemática para un espectador: reaparecer en su punto de reaparición
spectate
function gameover:util/load_respawn
execute if entity @s[tag=go.gm.creative] run gamemode creative @s
execute if entity @s[tag=go.gm.adventure] run gamemode adventure @s
execute unless entity @s[tag=go.gm.creative] unless entity @s[tag=go.gm.adventure] run gamemode survival @s
tag @s remove go.in_cine
tag @s remove go.watch
tag @s remove go.aud
tag @s remove go.gm.creative
tag @s remove go.gm.adventure
scoreboard players reset @s go.respawn
scoreboard players reset @s go.skip
scoreboard players reset @s go.mem
scoreboard players reset @s go.deaths
scoreboard players set @s go.life 0
execute store result storage gameover:tmp rq.id int 1 run scoreboard players get @s go.id
function gameover:mem/hist_clear with storage gameover:tmp rq
title @s clear
dialog clear @s
stopsound @s record
effect clear @s minecraft:darkness
effect clear @s minecraft:nausea
effect clear @s minecraft:blindness
effect clear @s minecraft:night_vision
execute at @s run playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.2
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.6 0.4 0.3 40 force @s
