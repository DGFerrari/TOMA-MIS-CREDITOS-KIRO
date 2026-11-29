# Decide qué animación usar (go.kind):
#  0 genérica, 1 caída, 2 proyectil, 3 cuerpo a cuerpo, 4 explosión,
#  5 fuego/lava, 6 ahogado, 7 magia/wither, 8 vacío, 9 congelado
scoreboard players set @s go.kind 0

# Respaldo: último daño recibido hace menos de 5 s
scoreboard players set #age go.tmp 99999
execute if score @s go.dtime matches -2147483648.. run scoreboard players operation #age go.tmp = #now go.tmp
execute if score @s go.dtime matches -2147483648.. run scoreboard players operation #age go.tmp -= @s go.dtime
execute if score #age go.tmp matches ..100 if score @s go.dtype matches 0.. run scoreboard players operation @s go.kind = @s go.dtype

# Lo normal: el tipo del golpe mortal
execute if score @s go.dkind matches 0.. run scoreboard players operation @s go.kind = @s go.dkind

scoreboard players reset @s go.dkind
scoreboard players reset @s go.dtype
scoreboard players reset @s go.dtime
