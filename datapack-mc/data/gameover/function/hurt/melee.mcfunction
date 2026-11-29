# Recompensa del advancement gameover:hurt/melee (daño de tipo melee)
advancement revoke @s only gameover:hurt/melee
scoreboard players set @s go.dtype 3
function gameover:hurt/record
