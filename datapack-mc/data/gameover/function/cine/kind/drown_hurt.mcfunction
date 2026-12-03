execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run damage @s 2 minecraft:generic
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:bubble ~ ~1.6 ~ 0.2 0.2 0.2 0.1 15 force @a[tag=go.aud]
playsound minecraft:entity.player.hurt_drown master @a[tag=go.aud] ~ ~ ~ 1 0.75
