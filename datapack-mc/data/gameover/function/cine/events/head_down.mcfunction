# Agacha la cabeza, sin fuerzas
execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ 180 60
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:smoke ~ ~0.8 ~ 0.2 0.3 0.2 0.01 10 force @a[tag=go.aud]