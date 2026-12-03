# Efectos del recuerdo (go.mt = ticks en la escena): destellos y acciones en bucle
scoreboard players operation #mm go.tmp = @s go.mt
scoreboard players operation #mm go.tmp %= #5 go.tmp
execute if score #mm go.tmp matches 0 at @e[tag=go.mbody,tag=go.mine,limit=1] run particle minecraft:end_rod ~ ~1 ~ 0.7 0.9 0.7 0.01 2 force @a[tag=go.aud]
execute if score #mm go.tmp matches 2 at @e[tag=go.mbody,tag=go.mine,limit=1] run particle minecraft:enchant ~ ~1.2 ~ 0.6 0.8 0.6 0.4 6 force @a[tag=go.aud]
scoreboard players operation #mm go.tmp = @s go.mt
scoreboard players operation #mm go.tmp %= #20 go.tmp
execute if score #mm go.tmp matches 0 run swing @e[tag=go.mswing,tag=go.mine] mainhand whack 8t
execute if score #mm go.tmp matches 10 run swing @e[tag=go.mfight,tag=go.mine] mainhand whack 8t
execute if score #mm go.tmp matches 3 at @e[tag=go.mfight,tag=go.mine,tag=go.mvis] run particle minecraft:crit ~ ~1 ~ 0.3 0.4 0.3 0.2 6 force @a[tag=go.aud]
execute if score #mm go.tmp matches 13 at @e[tag=go.mswing,tag=go.mine] run particle minecraft:sweep_attack ^ ^1.2 ^0.8 0 0 0 0 1 force @a[tag=go.aud]
execute if score #mm go.tmp matches 0 at @e[tag=go.msprint,tag=go.mine] run particle minecraft:cloud ~ ~0.1 ~ 0.2 0 0.2 0.02 3 force @a[tag=go.aud]