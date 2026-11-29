# Macro: $(id) jugador, $(i) índice del logro -> storage gameover:tmp mcur (recuerdo + datos del logro)
data remove storage gameover:tmp mcur
$data modify storage gameover:tmp mcur set from storage gameover:ach p$(id).list[$(i)].mem
$data modify storage gameover:tmp mcur.key set from storage gameover:ach p$(id).list[$(i)].key
$data modify storage gameover:tmp mcur.who set from storage gameover:ach p$(id).list[$(i)].who
$data modify storage gameover:tmp mcur.time set from storage gameover:ach p$(id).list[$(i)].time
data modify storage gameover:tmp mcur.color set value "gold"
$data modify storage gameover:tmp mcur.color set from storage gameover:ach p$(id).list[$(i)].color
