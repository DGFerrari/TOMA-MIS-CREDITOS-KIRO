# Ahogado: boquea buscando aire, se le escapan las burbujas y acaba flotando boca abajo
execute if score #t go.tmp matches 1 run playsound minecraft:ambient.underwater.enter master @a[tag=go.aud] ~ ~ ~ 1 0.8

scoreboard players operation #m go.tmp = #t go.tmp
scoreboard players operation #m go.tmp %= #4 go.tmp
execute if score #t go.tmp matches ..70 if score #m go.tmp matches 0 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:bubble ~ ~1.6 ~ 0.1 0.1 0.1 0.05 6 force @a[tag=go.aud]
execute if score #t go.tmp matches ..70 if score #m go.tmp matches 2 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:bubble_pop ~ ~1.9 ~ 0.15 0.1 0.15 0.02 4 force @a[tag=go.aud]
execute if score #t go.tmp matches ..70 if score #m go.tmp matches 2 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:splash ~ ~1.8 ~ 0.2 0.1 0.2 0.1 6 force @a[tag=go.aud]
execute if score #t go.tmp matches ..70 if score #m20 go.tmp matches 10 run playsound minecraft:block.bubble_column.upwards_inside master @a[tag=go.aud] ~ ~ ~ 1 0.8

# Boquea mirando hacia arriba, a un lado y a otro
execute if score #t go.tmp matches 8 as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ 160 -50
execute if score #t go.tmp matches 14 as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ 200 -40
execute if score #t go.tmp matches 18 as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ 170 -55

execute if score #t go.tmp matches 5 run function gameover:cine/kind/drown_hurt
execute if score #t go.tmp matches 22 run function gameover:cine/kind/drown_hurt
execute if score #t go.tmp matches 30 run function gameover:cine/events/kneel
execute if score #t go.tmp matches 39 run function gameover:cine/kind/drown_hurt
execute if score #t go.tmp matches 50 run data modify entity @e[tag=go.body,tag=go.mine,limit=1] pose set value "swimming"
execute if score #t go.tmp matches 56 run function gameover:cine/kind/drown_hurt
execute if score #t go.tmp matches 72 run function gameover:cine/events/collapse

# Últimas burbujas sobre el cuerpo
execute if score #t go.tmp matches 93..159 if score #m20 go.tmp matches 0 at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:bubble ~ ~0.5 ~ 0.2 0.1 0.2 0.05 3 force @a[tag=go.aud]