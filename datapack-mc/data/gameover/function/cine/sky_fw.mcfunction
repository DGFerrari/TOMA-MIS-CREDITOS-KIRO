# Fuego artificial alrededor de la escena (foco), con posición y color al azar
execute store result storage gameover:tmp fw.c1 int 1 run random value 0..16777215
execute store result storage gameover:tmp fw.c2 int 1 run random value 0..16777215
execute store result storage gameover:tmp fw.x int 1 run random value -14..14
execute store result storage gameover:tmp fw.y int 1 run random value 0..3
execute store result storage gameover:tmp fw.z int 1 run random value -14..14
function gameover:cine/sky_fw_corpse with storage gameover:tmp fw
