effect clear @s minecraft:darkness
playsound minecraft:entity.breeze.wind_burst master @s ~ ~ ~ 1 0.8
playsound minecraft:entity.firework_rocket.launch master @s ~ ~ ~ 1 0.6
playsound minecraft:item.elytra.flying master @s ~ ~ ~ 0.5 1.4
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:explosion ~ ~1 ~ 0.5 0.5 0.5 0 3 force @s
