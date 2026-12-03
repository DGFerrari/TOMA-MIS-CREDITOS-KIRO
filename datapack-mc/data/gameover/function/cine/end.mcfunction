# Fin de la cinemática: volver al punto de reaparición
function gameover:util/tag_mine

# Los espectadores reaparecen con el protagonista
execute as @a[tag=go.watch] at @s run function gameover:share/end
tag @s remove go.rskip

# Si había un recuerdo montado, devolver sus bloques; parar el Staff Roll; olvidar la memoria de 5 s
function gameover:mem/clear
stopsound @a[tag=go.aud] record
tag @s remove go.rfin
execute store result storage gameover:tmp rq.id int 1 run scoreboard players get @s go.id
function gameover:mem/hist_clear with storage gameover:tmp rq

spectate
function gameover:util/load_respawn
scoreboard players reset @s go.respawn

execute if entity @s[tag=go.gm.creative] run gamemode creative @s
execute if entity @s[tag=go.gm.adventure] run gamemode adventure @s
execute unless entity @s[tag=go.gm.creative] unless entity @s[tag=go.gm.adventure] run gamemode survival @s

# Limpiar escena
tp @e[tag=go.mine] ~ -1000 ~
kill @e[tag=go.mine]

tag @s remove go.in_cine
# Devolver la hora del día cuando ya no queda nadie en cinemática
execute if score #night go.tmp matches 1 unless entity @a[tag=go.in_cine] run function gameover:cine/night_restore
scoreboard players reset @s go.ph
scoreboard players reset @s go.pt
scoreboard players reset @s go.cd
scoreboard players reset @s go.ch
scoreboard players reset @s go.cpi
scoreboard players reset @s go.mem
effect clear @a[tag=go.aud] minecraft:night_vision
tag @s remove go.gm.creative
tag @s remove go.gm.adventure
scoreboard players reset @s go.timer
scoreboard players reset @s go.deaths
scoreboard players reset @s go.kind
scoreboard players reset @s go.bh
scoreboard players reset @s go.shake

# Nueva vida: el contador vuelve a 0
scoreboard players set @s go.life 0
title @a[tag=go.aud] clear
dialog clear @a[tag=go.aud]
tag @s remove go.menu
scoreboard players reset @s go.mt
scoreboard players reset @s go.car
effect clear @a[tag=go.aud] minecraft:darkness
effect clear @a[tag=go.aud] minecraft:nausea
effect clear @a[tag=go.aud] minecraft:blindness

execute at @s run playsound minecraft:block.beacon.activate master @a[tag=go.aud] ~ ~ ~ 1 1.2
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.4 0.6 0.4 0.3 40 force @a[tag=go.aud]