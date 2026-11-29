execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run damage @s 2 minecraft:generic
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:witch ~ ~1 ~ 0.3 0.5 0.3 0.3 25 force @s
playsound minecraft:entity.witch.hurt master @s ~ ~ ~ 0.6 0.6
playsound minecraft:entity.player.hurt master @s ~ ~ ~ 1 0.75
