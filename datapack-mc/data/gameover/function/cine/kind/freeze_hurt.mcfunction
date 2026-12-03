execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run damage @s 2 minecraft:generic
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:snowflake ~ ~1 ~ 0.3 0.5 0.3 0.1 15 force @a[tag=go.aud]
playsound minecraft:entity.player.hurt_freeze master @a[tag=go.aud] ~ ~ ~ 1 0.75
