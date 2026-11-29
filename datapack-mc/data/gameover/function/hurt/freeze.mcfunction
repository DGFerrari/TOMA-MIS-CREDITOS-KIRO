# Recompensa del advancement gameover:hurt/freeze (daño de tipo freeze)
advancement revoke @s only gameover:hurt/freeze
scoreboard players set @s go.dtype 9
function gameover:hurt/record
