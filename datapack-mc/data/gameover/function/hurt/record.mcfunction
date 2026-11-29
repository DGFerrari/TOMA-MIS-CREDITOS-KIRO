# Guarda cuándo se recibió el último daño (go.dtype ya está puesto)
scoreboard players operation @s go.dtime = #now go.tmp

# Si este golpe acaba de matar al jugador (deathCount ya subió), fijar el tipo de muerte
execute if score @s go.deaths matches 1.. run scoreboard players operation @s go.dkind = @s go.dtype
