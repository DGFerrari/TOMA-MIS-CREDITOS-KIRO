# #k = tipo de muerte, #t = tick de la cinemática
execute if score #k go.tmp matches 0 run function gameover:cine/kind/generic
execute if score #k go.tmp matches 1 run function gameover:cine/kind/fall
execute if score #k go.tmp matches 2 run function gameover:cine/kind/projectile
execute if score #k go.tmp matches 3 run function gameover:cine/kind/melee
execute if score #k go.tmp matches 4 run function gameover:cine/kind/explosion
execute if score #k go.tmp matches 5 run function gameover:cine/kind/fire
execute if score #k go.tmp matches 6 run function gameover:cine/kind/drown
execute if score #k go.tmp matches 7 run function gameover:cine/kind/magic
execute if score #k go.tmp matches 8 run function gameover:cine/kind/void
execute if score #k go.tmp matches 9 run function gameover:cine/kind/freeze
execute if score #k go.tmp matches 10 run function gameover:win/anim
