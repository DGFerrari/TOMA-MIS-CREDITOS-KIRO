# Macro: $(u). Posición en este fotograma (A) y en el siguiente (B)
data remove storage gameover:tmp A
data remove storage gameover:tmp B
$data modify storage gameover:tmp A set from storage gameover:tmp FA.m[{u:$(u)}]
$data modify storage gameover:tmp B set from storage gameover:tmp FB.m[{u:$(u)}]
# No estaba en ninguno de los dos: se esconde (con una nube si acaba de desaparecer, p. ej. lo mataron)
execute unless data storage gameover:tmp A unless data storage gameover:tmp B run return run function gameover:mem/rp_hide
execute unless data storage gameover:tmp A run data modify storage gameover:tmp A set from storage gameover:tmp B
execute unless data storage gameover:tmp B run data modify storage gameover:tmp B set from storage gameover:tmp A
tag @s add go.mvis
function gameover:mem/lerp
function gameover:mem/lerp_tp with storage gameover:tmp L
