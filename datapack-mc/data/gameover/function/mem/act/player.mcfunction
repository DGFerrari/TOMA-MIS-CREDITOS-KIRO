# Ejecutado como el jugador: qué estaba haciendo -> storage gameover:tmp pa {pose, fire, atk, sprint, ride}
# Cada comprobación con predicado va en su propio archivo: si alguna fallara al cargar, el resto sigue.
data modify storage gameover:tmp pa set value {pose:"standing"}

# ¿Estaba pegando? (ha hecho daño en los últimos 3 s)
scoreboard players set #patk go.tmp 0
scoreboard players set #age go.tmp 99999
execute if score @s go.atk matches -2147483648.. run scoreboard players operation #age go.tmp = #now go.tmp
execute if score @s go.atk matches -2147483648.. run scoreboard players operation #age go.tmp -= @s go.atk
execute if score #age go.tmp matches ..60 run scoreboard players set #patk go.tmp 1

function gameover:mem/act/sneak
function gameover:mem/act/swim
function gameover:mem/act/sprint
execute if data entity @s {FallFlying:1b} run data modify storage gameover:tmp pa.pose set value "fall_flying"
execute if data entity @s SleepingX run data modify storage gameover:tmp pa.pose set value "sleeping"
execute if data entity @s sleeping_pos run data modify storage gameover:tmp pa.pose set value "sleeping"
execute store result score #fi go.tmp run data get entity @s Fire
execute if score #fi go.tmp matches 1.. run data modify storage gameover:tmp pa.fire set value 1b
execute if score #patk go.tmp matches 1 run data modify storage gameover:tmp pa.atk set value 1b
execute if entity @e[tag=go.tmpveh] run data modify storage gameover:tmp pa.ride set value 1b
