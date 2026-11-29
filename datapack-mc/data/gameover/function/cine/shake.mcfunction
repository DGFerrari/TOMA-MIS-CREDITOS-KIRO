# Sacude la cámara arriba/abajo mientras go.shake > 0
scoreboard players remove @s go.shake 1
scoreboard players operation #sk go.tmp = @s go.shake
scoreboard players operation #sk go.tmp %= #2 go.tmp
execute if score #sk go.tmp matches 0 run scoreboard players add #h go.tmp 25
execute if score #sk go.tmp matches 1 run scoreboard players remove #h go.tmp 25
