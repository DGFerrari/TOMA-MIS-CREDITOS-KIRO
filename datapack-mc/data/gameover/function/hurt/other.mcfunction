# Cualquier otro daño (cactus, asfixia, /kill...)
advancement revoke @s only gameover:hurt/other
scoreboard players set @s go.dtype 0
function gameover:hurt/record
