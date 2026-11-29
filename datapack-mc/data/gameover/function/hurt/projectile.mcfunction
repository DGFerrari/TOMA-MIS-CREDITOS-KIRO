# Recompensa del advancement gameover:hurt/projectile (daño de tipo projectile)
advancement revoke @s only gameover:hurt/projectile
scoreboard players set @s go.dtype 2
function gameover:hurt/record
