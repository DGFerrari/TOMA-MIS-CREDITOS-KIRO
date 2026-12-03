# Fuego / lava: arde entero, se retuerce y se consume
execute if score #t go.tmp matches 1 run data modify entity @e[tag=go.body,tag=go.mine,limit=1] HasVisualFire set value 1b
execute if score #t go.tmp matches 1 run playsound minecraft:item.firecharge.use master @a[tag=go.aud] ~ ~ ~ 1 0.7

scoreboard players operation #m go.tmp = #t go.tmp
scoreboard players operation #m go.tmp %= #3 go.tmp
execute if score #t go.tmp matches ..75 if score #m go.tmp matches 0 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:flame ~ ~0.9 ~ 0.25 0.5 0.25 0.02 6 force @a[tag=go.aud]
execute if score #t go.tmp matches ..75 if score #m go.tmp matches 1 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:large_smoke ~ ~1.4 ~ 0.2 0.3 0.2 0.01 2 force @a[tag=go.aud]
execute if score #t go.tmp matches ..75 if score #m go.tmp matches 2 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:lava ~ ~0.6 ~ 0.2 0.3 0.2 0 1 force @a[tag=go.aud]
execute if score #t go.tmp matches ..75 if score #m20 go.tmp matches 10 run playsound minecraft:block.fire.ambient master @a[tag=go.aud] ~ ~ ~ 1 0.8

execute if score #t go.tmp matches 5 run function gameover:cine/kind/fire_hurt
execute if score #t go.tmp matches 22 run function gameover:cine/kind/fire_hurt
execute if score #t go.tmp matches 30 run function gameover:cine/events/kneel
execute if score #t go.tmp matches 39 run function gameover:cine/kind/fire_hurt
execute if score #t go.tmp matches 48 run function gameover:cine/events/head_down
execute if score #t go.tmp matches 56 run function gameover:cine/kind/fire_hurt
execute if score #t go.tmp matches 72 run function gameover:cine/events/collapse
execute if score #t go.tmp matches 72 run playsound minecraft:block.fire.extinguish master @a[tag=go.aud] ~ ~ ~ 1 0.6

# Restos humeantes
execute if score #t go.tmp matches 93..159 if score #m go.tmp matches 0 at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:campfire_cosy_smoke ~ ~0.2 ~ 0.3 0 0.3 0.01 1 force @a[tag=go.aud]