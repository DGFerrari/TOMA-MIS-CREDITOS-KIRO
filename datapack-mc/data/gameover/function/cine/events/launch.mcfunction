effect clear @a[tag=go.aud] minecraft:darkness
playsound minecraft:entity.breeze.wind_burst master @a[tag=go.aud] ~ ~ ~ 1 0.8
playsound minecraft:entity.firework_rocket.launch master @a[tag=go.aud] ~ ~ ~ 1 0.6
playsound minecraft:item.elytra.flying master @a[tag=go.aud] ~ ~ ~ 0.5 1.4
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:explosion ~ ~1 ~ 0.5 0.5 0.5 0 3 force @a[tag=go.aud]