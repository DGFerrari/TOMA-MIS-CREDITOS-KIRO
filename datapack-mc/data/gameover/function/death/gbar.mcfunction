# Macro: $(gf) $(ge) -> barra global d.gbf / d.gbe (20 segmentos)
$data modify storage gameover:tmp d.gbf set from storage gameover:const bar20[$(gf)]
$data modify storage gameover:tmp d.gbe set from storage gameover:const bar20[$(ge)]
