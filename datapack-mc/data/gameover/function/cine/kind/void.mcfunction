# Vacío: el cuerpo cae hacia la oscuridad y la cámara lo sigue mirando hacia abajo
execute if score #t go.tmp matches 1 run playsound minecraft:entity.enderman.teleport master @a[tag=go.aud] ~ ~ ~ 1 0.5
execute if score #t go.tmp matches 1 run playsound minecraft:item.elytra.flying master @a[tag=go.aud] ~ ~ ~ 0.6 0.8
execute if score #t go.tmp matches 1 run data modify entity @e[tag=go.body,tag=go.mine,limit=1] pose set value "fall_flying"

execute if score #t go.tmp matches 1..44 run function gameover:cine/kind/void_step
execute if score #t go.tmp matches 45 as @e[tag=go.body,tag=go.mine,limit=1] at @s run damage @s 1000 minecraft:generic
execute if score #t go.tmp matches 45 run playsound minecraft:entity.player.death master @a[tag=go.aud] ~ ~ ~ 0.6 0.5
