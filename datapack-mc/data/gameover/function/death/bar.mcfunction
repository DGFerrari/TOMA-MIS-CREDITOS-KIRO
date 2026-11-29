# Macro: $(f) segmentos llenos, $(e) vacíos -> sec.bf / sec.be
$data modify storage gameover:tmp sec.bf set from storage gameover:const bar[$(f)]
$data modify storage gameover:tmp sec.be set from storage gameover:const bar[$(e)]
