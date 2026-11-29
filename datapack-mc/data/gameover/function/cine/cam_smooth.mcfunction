# Cada valor se acerca a su objetivo una fracción de lo que le falta (más fracción = más rápido)
# Distancia y altura: 1/8
scoreboard players operation #e go.tmp = #d go.tmp
scoreboard players operation #e go.tmp -= @s go.cd
scoreboard players operation #e go.tmp /= #8 go.tmp
scoreboard players operation @s go.cd += #e go.tmp
scoreboard players operation #e go.tmp = #h go.tmp
scoreboard players operation #e go.tmp -= @s go.ch
scoreboard players operation #e go.tmp /= #8 go.tmp
scoreboard players operation @s go.ch += #e go.tmp
# Punto mirado (altura): 1/12
scoreboard players operation #e go.tmp = #lh go.tmp
scoreboard players operation #e go.tmp -= @s go.clh
scoreboard players operation #e go.tmp /= #12 go.tmp
scoreboard players operation @s go.clh += #e go.tmp
# Velocidad de giro: 1/20
scoreboard players operation #e go.tmp = #ys go.tmp
scoreboard players operation #e go.tmp -= @s go.cys
scoreboard players operation #e go.tmp /= #20 go.tmp
execute if score #e go.tmp matches 0 run scoreboard players operation @s go.cys = #ys go.tmp
scoreboard players operation @s go.cys += #e go.tmp
# Posición mirada: 1/5 (sigue al cuerpo sin tirones)
scoreboard players operation #e go.tmp = #fx go.tmp
scoreboard players operation #e go.tmp -= @s go.lx
scoreboard players operation #e go.tmp /= #5 go.tmp
scoreboard players operation @s go.lx += #e go.tmp
scoreboard players operation #e go.tmp = #fy go.tmp
scoreboard players operation #e go.tmp -= @s go.ly
scoreboard players operation #e go.tmp /= #5 go.tmp
scoreboard players operation @s go.ly += #e go.tmp
scoreboard players operation #e go.tmp = #fz go.tmp
scoreboard players operation #e go.tmp -= @s go.lz
scoreboard players operation #e go.tmp /= #5 go.tmp
scoreboard players operation @s go.lz += #e go.tmp
