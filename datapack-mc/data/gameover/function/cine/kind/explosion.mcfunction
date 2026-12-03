# Explosión: mecha, ¡BOOM!, sale volando dando vueltas y cae
execute if score #t go.tmp matches 1 run playsound minecraft:entity.creeper.primed master @a[tag=go.aud] ~ ~ ~ 1 0.8
execute if score #t go.tmp matches 6 as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ 140 0
execute if score #t go.tmp matches 12 as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ 220 0
execute if score #t go.tmp matches 17 as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ 180 30
execute if score #t go.tmp matches 1..19 at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:smoke ~ ~0.2 ~ 0.6 0.1 0.6 0.01 3 force @a[tag=go.aud]
execute if score #t go.tmp matches 20 run function gameover:cine/kind/explosion_blast
execute if score #t go.tmp matches 21..39 run function gameover:cine/kind/explosion_fly
execute if score #t go.tmp matches 40 run function gameover:cine/kind/explosion_land
execute if score #t go.tmp matches 46 run function gameover:cine/events/collapse
execute if score #t go.tmp matches 66 run function gameover:cine/events/corpse

# Cráter humeante
execute if score #t go.tmp matches 20..150 at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:large_smoke ~ ~0.2 ~ 0.7 0.1 0.7 0.01 2 force @a[tag=go.aud]