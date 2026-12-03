# Caída: el cuerpo cae acelerando y se estampa de cara contra el suelo
execute if score #t go.tmp matches 1..15 run function gameover:cine/kind/fall_step
execute if score #t go.tmp matches 16 run function gameover:cine/kind/fall_impact

# Queda tirado, intenta levantarse y no puede
execute if score #t go.tmp matches 26 run function gameover:cine/events/hurt
execute if score #t go.tmp matches 38 run function gameover:cine/kind/fall_twitch
execute if score #t go.tmp matches 46 run data modify entity @e[tag=go.body,tag=go.mine,limit=1] pose set value "swimming"
execute if score #t go.tmp matches 46 run playsound minecraft:entity.player.small_fall master @a[tag=go.aud] ~ ~ ~ 1 0.6
execute if score #t go.tmp matches 56 run function gameover:cine/events/hurt
execute if score #t go.tmp matches 72 run function gameover:cine/events/collapse
