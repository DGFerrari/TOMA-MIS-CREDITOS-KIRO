# Victoria: los dos se acercan, chocan las manos y lo celebran con fuegos artificiales
execute if score #t go.tmp matches 1 run playsound minecraft:entity.player.levelup master @a[tag=go.aud] ~ ~ ~ 1 0.8

# Caminan uno hacia el otro (1.56 bloques cada uno)
execute if score #t go.tmp matches 1..30 as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ^ ^ ^0.052
execute if score #t go.tmp matches 1..30 as @e[tag=go.partner,tag=go.mine,limit=1] at @s run tp @s ^ ^ ^0.052
scoreboard players operation #m go.tmp = #t go.tmp
scoreboard players operation #m go.tmp %= #5 go.tmp
execute if score #t go.tmp matches 1..30 if score #m go.tmp matches 0 run playsound minecraft:block.grass.step master @a[tag=go.aud] ~ ~ ~ 0.6 1

# ¡Choca esos cinco! (mano derecha de uno con la izquierda del otro: las dos del mismo lado)
execute if score #t go.tmp matches 32 run swing @e[tag=go.body,tag=go.mine] mainhand whack 8t
execute if score #t go.tmp matches 32 run swing @e[tag=go.partner,tag=go.mine] offhand whack 8t
execute if score #t go.tmp matches 35 run function gameover:win/clap

# Celebración
execute if score #t go.tmp matches 44 at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:heart ~ ~2.2 ~ 0.6 0.2 0.6 0 8 force @a[tag=go.aud]
execute if score #t go.tmp matches 50 at @e[tag=go.pivot,tag=go.mine,limit=1] run function gameover:win/firework {x:3,z:2,c1:16766720,c2:16711680}
execute if score #t go.tmp matches 56 run swing @e[tag=go.body,tag=go.mine] offhand whack 6t
execute if score #t go.tmp matches 56 run swing @e[tag=go.partner,tag=go.mine] mainhand whack 6t
execute if score #t go.tmp matches 62 at @e[tag=go.pivot,tag=go.mine,limit=1] run function gameover:win/firework {x:-3,z:-2,c1:65535,c2:16777215}
execute if score #t go.tmp matches 68 run swing @e[tag=go.body,tag=go.mine] mainhand whack 6t
execute if score #t go.tmp matches 68 run swing @e[tag=go.partner,tag=go.mine] offhand whack 6t
execute if score #t go.tmp matches 74 at @e[tag=go.pivot,tag=go.mine,limit=1] run function gameover:win/firework {x:2,z:-3,c1:65280,c2:16753920}
execute if score #t go.tmp matches 90 at @e[tag=go.pivot,tag=go.mine,limit=1] run function gameover:win/firework {x:-2,z:3,c1:16711935,c2:16766720}
execute if score #t go.tmp matches 110 at @e[tag=go.pivot,tag=go.mine,limit=1] run function gameover:win/firework {x:0,z:4,c1:16766720,c2:16777215}
execute if score #t go.tmp matches 36..150 if score #m go.tmp matches 0 at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:end_rod ~ ~1.5 ~ 1.5 1 1.5 0.02 3 force @a[tag=go.aud]