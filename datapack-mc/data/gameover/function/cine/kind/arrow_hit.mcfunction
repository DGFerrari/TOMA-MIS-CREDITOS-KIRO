# Impacto: sangre, quejido y el cuerpo se echa hacia atrás un instante
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:damage_indicator ~ ~1.1 ~ 0.15 0.2 0.15 0.1 4 force @a[tag=go.aud]
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:crimson_spore ~ ~1.1 ~ 0.2 0.3 0.2 0 15 force @a[tag=go.aud]
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:crit ~ ~1.1 ~-0.3 0.1 0.1 0.1 0.3 8 force @a[tag=go.aud]
execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ 180 -25
playsound minecraft:entity.arrow.hit_player master @a[tag=go.aud] ~ ~ ~ 1 0.8
playsound minecraft:entity.player.hurt master @a[tag=go.aud] ~ ~ ~ 1 0.75
