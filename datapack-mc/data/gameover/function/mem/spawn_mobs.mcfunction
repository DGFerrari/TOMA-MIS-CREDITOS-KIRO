# En la posición del recuerdo: crea los mobs guardados (lista gameover:tmp mlist, uno por llamada)
execute unless data storage gameover:tmp mlist[0] run return 0
data modify storage gameover:tmp m1 set from storage gameover:tmp mlist[0]
data remove storage gameover:tmp mlist[0]
function gameover:mem/spawn_mob with storage gameover:tmp m1
function gameover:mem/spawn_mobs
