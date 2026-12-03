# El primero en morir: su cinemática es la que verán todos
function gameover:start
# Hardcore compartido: los demás mueren con él
execute if entity @s[tag=go.in_cine] run kill @a[tag=!go.in_cine,gamemode=!spectator]
