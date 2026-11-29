# Esperando en el menú: reaparecer al pulsar el botón (o a los 5 min por seguridad),
# o ir a un recuerdo si ha pulsado un logro (trigger go.mem = nº del logro)
scoreboard players add @s go.mt 1
execute if score @s go.respawn matches 1.. run return run function gameover:cine/end
execute if score @s go.mem matches 9999 run scoreboard players set @s go.mem 0
execute if score @s go.mem matches 1.. run return run function gameover:mem/start
execute if score @s go.mt matches 6000.. run return run function gameover:cine/end
