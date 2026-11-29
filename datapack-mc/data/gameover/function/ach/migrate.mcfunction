# Pasa el registro de logros al formato por apartados: se borra y se vuelve a registrar en silencio
scoreboard objectives remove go.got
scoreboard objectives add go.got dummy
data modify storage gameover:log list set value []
data remove storage gameover:log buttons
data remove storage gameover:log m
data remove storage gameover:log b
scoreboard players set #logn go.tmp 0
scoreboard players reset #loginit go.tmp
data modify storage gameover:log v set value 4
