# Ejecutado como el jugador: qué estaba haciendo -> e.mem.pose (pose del maniquí) y banderas.
# Cada comprobación con predicado va en su propio archivo: si alguna fallara al cargar, el resto sigue.
data modify storage gameover:tmp e.mem.pose set value "standing"
function gameover:mem/act/sneak
function gameover:mem/act/swim
function gameover:mem/act/sprint
execute if data entity @s {FallFlying:1b} run data modify storage gameover:tmp e.mem.pose set value "fall_flying"
execute if data entity @s SleepingX run data modify storage gameover:tmp e.mem.pose set value "sleeping"
execute if data entity @s sleeping_pos run data modify storage gameover:tmp e.mem.pose set value "sleeping"
execute store result score #fi go.tmp run data get entity @s Fire
execute if score #fi go.tmp matches 1.. run data modify storage gameover:tmp e.mem.fire set value 1b
execute if score #patk go.tmp matches 1 run data modify storage gameover:tmp e.mem.atk set value 1b
execute if entity @e[tag=go.tmpveh] run data modify storage gameover:tmp e.mem.ride set value 1b
