# Cuerpo a cuerpo: una paliza de golpes que lo van empujando hacia atrás
execute if score #t go.tmp matches 5 run function gameover:cine/kind/melee_hit
execute if score #t go.tmp matches 14 run function gameover:cine/kind/melee_hit
execute if score #t go.tmp matches 24 run function gameover:cine/kind/melee_hit
execute if score #t go.tmp matches 30 run function gameover:cine/events/kneel
execute if score #t go.tmp matches 38 run function gameover:cine/kind/melee_hit
execute if score #t go.tmp matches 48 run function gameover:cine/events/head_down
execute if score #t go.tmp matches 54 run function gameover:cine/kind/melee_hit
execute if score #t go.tmp matches 68 run function gameover:cine/kind/melee_hit
execute if score #t go.tmp matches 68 run playsound minecraft:entity.player.attack.knockback master @a[tag=go.aud] ~ ~ ~ 1 0.6
execute if score #t go.tmp matches 72 run function gameover:cine/events/collapse
