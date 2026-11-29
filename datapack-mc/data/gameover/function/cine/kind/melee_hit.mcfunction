# Golpe de frente: tajo, críticos, parpadeo rojo y retroceso
execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run damage @s 2 minecraft:generic
execute as @e[tag=go.body,tag=go.mine,limit=1] at @s rotated ~ 0 run tp @s ^ ^ ^-0.12
execute at @e[tag=go.body,tag=go.mine,limit=1] rotated as @e[tag=go.body,tag=go.mine,limit=1] rotated ~ 0 run particle minecraft:sweep_attack ^ ^1.1 ^0.6 0 0 0 0 1 force @s
execute at @e[tag=go.body,tag=go.mine,limit=1] rotated as @e[tag=go.body,tag=go.mine,limit=1] rotated ~ 0 run particle minecraft:crit ^ ^1.1 ^0.4 0.2 0.2 0.2 0.4 12 force @s
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:damage_indicator ~ ~1 ~ 0.2 0.3 0.2 0.1 3 force @s
playsound minecraft:entity.player.attack.strong master @s ~ ~ ~ 1 0.8
playsound minecraft:entity.player.attack.crit master @s ~ ~ ~ 0.8 0.9
playsound minecraft:entity.player.hurt master @s ~ ~ ~ 1 0.75
