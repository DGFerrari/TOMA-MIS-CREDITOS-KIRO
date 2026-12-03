# Golpe final: el mannequin muere y cae de lado (animación de muerte real)
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:damage_indicator ~ ~1 ~ 0.2 0.4 0.2 0.1 8 force @a[tag=go.aud]
execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run damage @s 1000 minecraft:generic
playsound minecraft:entity.player.death master @a[tag=go.aud] ~ ~ ~ 1 0.7
