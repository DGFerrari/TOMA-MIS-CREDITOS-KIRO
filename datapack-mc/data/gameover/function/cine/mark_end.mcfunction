# Fase 1 -> 2: se quitan el círculo y la flecha y empieza el carrusel
execute at @e[tag=go.ring,tag=go.mine,limit=1] run particle minecraft:poof ~ ~0.5 ~ 1 0.3 1 0.05 30 force @a[tag=go.aud]
kill @e[tag=go.ring,tag=go.mine]
kill @e[tag=go.arrow,tag=go.mine]
playsound minecraft:entity.item.pickup master @a[tag=go.aud] ~ ~ ~ 1 0.6
scoreboard players set @s go.car 0
scoreboard players set @s go.cw 10
scoreboard players set @s go.pt 0
scoreboard players set @s go.ph 2
