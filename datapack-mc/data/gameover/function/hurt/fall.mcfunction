# Recompensa del advancement gameover:hurt/fall (daño de tipo fall)
advancement revoke @s only gameover:hurt/fall
scoreboard players set @s go.dtype 1
function gameover:hurt/record
