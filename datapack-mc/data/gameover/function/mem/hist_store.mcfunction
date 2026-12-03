# Macro: $(id). Anillo de 5 fotos por jugador en gameover:hist p<id>
$execute unless data storage gameover:hist p$(id) run data modify storage gameover:hist p$(id) set value []
$data modify storage gameover:hist p$(id) append from storage gameover:tmp snap
$execute store result score #hl go.tmp run data get storage gameover:hist p$(id)
$execute if score #hl go.tmp matches 6.. run data remove storage gameover:hist p$(id)[0]
