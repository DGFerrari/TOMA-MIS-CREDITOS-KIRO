# Fuego artificial con posición y color al azar
#  Victoria: en el horizonte, delante de la cámara.
#  Muerte normal: alrededor del cadáver, para que exploten dentro del plano de la cámara.
execute store result storage gameover:tmp fw.c1 int 1 run random value 0..16777215
execute store result storage gameover:tmp fw.c2 int 1 run random value 0..16777215
execute if score #k go.tmp matches 10 store result storage gameover:tmp fw.x int 1 run random value -22..22
execute if score #k go.tmp matches 10 store result storage gameover:tmp fw.y int 1 run random value -26..-16
execute if score #k go.tmp matches 10 store result storage gameover:tmp fw.z int 1 run random value 34..48
execute if score #k go.tmp matches 10 run return run function gameover:cine/sky_fw_m with storage gameover:tmp fw
execute store result storage gameover:tmp fw.x int 1 run random value -14..14
execute store result storage gameover:tmp fw.y int 1 run random value 0..3
execute store result storage gameover:tmp fw.z int 1 run random value -14..14
function gameover:cine/sky_fw_corpse with storage gameover:tmp fw
