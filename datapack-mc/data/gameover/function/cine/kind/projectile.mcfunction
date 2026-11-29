# Proyectil (esqueleto, ballesta, tridente...): le van impactando flechas de frente
execute if score #t go.tmp matches 5 run function gameover:cine/kind/arrow_shot
execute if score #t go.tmp matches 7 run function gameover:cine/kind/arrow_hit
execute if score #t go.tmp matches 20 run function gameover:cine/kind/arrow_shot
execute if score #t go.tmp matches 22 run function gameover:cine/kind/arrow_hit
execute if score #t go.tmp matches 30 run function gameover:cine/events/kneel
execute if score #t go.tmp matches 38 run function gameover:cine/kind/arrow_shot
execute if score #t go.tmp matches 40 run function gameover:cine/kind/arrow_hit
execute if score #t go.tmp matches 48 run function gameover:cine/events/head_down
execute if score #t go.tmp matches 56 run function gameover:cine/kind/arrow_shot
execute if score #t go.tmp matches 58 run function gameover:cine/kind/arrow_hit
execute if score #t go.tmp matches 69 run function gameover:cine/kind/arrow_shot
execute if score #t go.tmp matches 71 run function gameover:cine/kind/arrow_hit
execute if score #t go.tmp matches 72 run function gameover:cine/events/collapse
