# Esperando en el menú: reaparecer al pulsar el botón (o a los 60 s por seguridad)
scoreboard players add @s go.mt 1
execute if score @s go.respawn matches 1.. run return run function gameover:cine/end
execute if score @s go.mt matches 1200.. run return run function gameover:cine/end
