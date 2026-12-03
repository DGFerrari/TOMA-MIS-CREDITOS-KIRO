execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:explosion_emitter ~ ~0.5 ~ 0 0 0 0 1 force @a[tag=go.aud]
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:flame ~ ~0.5 ~ 0.6 0.4 0.6 0.15 40 force @a[tag=go.aud]
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:poof ~ ~0.5 ~ 0.8 0.4 0.8 0.1 30 force @a[tag=go.aud]
execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run damage @s 3 minecraft:generic
data modify entity @e[tag=go.body,tag=go.mine,limit=1] pose set value "swimming"
scoreboard players set @s go.shake 14
playsound minecraft:entity.generic.explode master @a[tag=go.aud] ~ ~ ~ 1 0.7
playsound minecraft:entity.player.hurt master @a[tag=go.aud] ~ ~ ~ 1 0.7
