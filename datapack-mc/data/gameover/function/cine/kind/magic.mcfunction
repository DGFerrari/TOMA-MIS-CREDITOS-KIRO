# Magia / veneno / wither: la energía lo levanta del suelo, convulsiona y lo suelta
execute if score #t go.tmp matches 1 run playsound minecraft:entity.illusioner.cast_spell master @a[tag=go.aud] ~ ~ ~ 1 0.6
execute if score #t go.tmp matches 1 run playsound minecraft:entity.wither.ambient master @a[tag=go.aud] ~ ~ ~ 0.4 0.6

# Levita: altura = t centésimas (0.7 bloques en el tick 70) y tiembla de lado a lado
execute if score #t go.tmp matches 1..70 run function gameover:cine/kind/magic_float

scoreboard players operation #m go.tmp = #t go.tmp
scoreboard players operation #m go.tmp %= #2 go.tmp
execute if score #t go.tmp matches ..71 if score #m go.tmp matches 0 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:witch ~ ~1 ~ 0.3 0.6 0.3 0.05 4 force @a[tag=go.aud]
execute if score #t go.tmp matches ..71 if score #m go.tmp matches 1 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:squid_ink ~ ~1 ~ 0.25 0.5 0.25 0.01 2 force @a[tag=go.aud]
execute if score #t go.tmp matches ..71 if score #m go.tmp matches 1 at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:enchant ~ ~0.1 ~ 0.6 0 0.6 0.5 4 force @a[tag=go.aud]
execute if score #t go.tmp matches 10 run function gameover:cine/kind/magic_hurt
execute if score #t go.tmp matches 30 run function gameover:cine/kind/magic_hurt
execute if score #t go.tmp matches 50 run function gameover:cine/kind/magic_hurt
execute if score #t go.tmp matches 64 run function gameover:cine/kind/magic_hurt

# Cae de golpe
execute if score #t go.tmp matches 71 run scoreboard players set @s go.bh 0
execute if score #t go.tmp matches 71 run scoreboard players set #yaw go.tmp 180
execute if score #t go.tmp matches 71 run function gameover:cine/place_body
execute if score #t go.tmp matches 72 run function gameover:cine/events/collapse
execute if score #t go.tmp matches 72 run playsound minecraft:entity.wither.death master @a[tag=go.aud] ~ ~ ~ 0.3 1.5
