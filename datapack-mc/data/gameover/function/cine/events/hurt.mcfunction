# Golpe: parpadeo rojo, partículas y quejido
execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run damage @s 2 minecraft:generic
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:damage_indicator ~ ~1 ~ 0.2 0.4 0.2 0.1 4 force @a[tag=go.aud]
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:crimson_spore ~ ~1 ~ 0.3 0.5 0.3 0 20 force @a[tag=go.aud]
playsound minecraft:entity.player.hurt master @a[tag=go.aud] ~ ~ ~ 1 0.75
