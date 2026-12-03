# Macro: $(u) $(type). Añade el mob a la lista de actores si no estaba; guarda su último estado y sus datos
execute store result score #ac go.tmp run data get storage gameover:tmp e.mem.actors
$execute unless data storage gameover:tmp e.mem.actors[{u:$(u)}] if score #ac go.tmp matches ..9 run data modify storage gameover:tmp e.mem.actors append value {u:$(u),type:"$(type)"}
$data modify storage gameover:tmp e.mem.actors[{u:$(u)}].last set from storage gameover:tmp ent
$data modify storage gameover:tmp e.mem.actors[{u:$(u)}].nbt set from storage gameover:tmp snapnbt[{u:$(u)}].nbt
