# Macro: $(id) $(i) -> storage gameover:tmp mcur (y gameover:mem p<id>.cur) con el recuerdo del plano
data remove storage gameover:tmp mcur
$data modify storage gameover:tmp rcur set from storage gameover:roll p$(id)[$(i)]
data modify storage gameover:tmp mcur set from storage gameover:tmp rcur.mem
data modify storage gameover:tmp mcur.key set from storage gameover:tmp rcur.key
data modify storage gameover:tmp mcur.who set from storage gameover:tmp rcur.who
data modify storage gameover:tmp mcur.time set from storage gameover:tmp rcur.time
data modify storage gameover:tmp mcur.color set value "gold"
data modify storage gameover:tmp mcur.color set from storage gameover:tmp rcur.color
$data modify storage gameover:mem p$(id).cur set from storage gameover:tmp mcur
