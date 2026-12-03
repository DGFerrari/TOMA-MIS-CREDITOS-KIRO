# Macro: $(name) $(bx) $(by) $(bz) $(pid) $(dim). En la dimensión del recuerdo.
# 1) guarda cómo está ahora la zona  2) pone la foto del recuerdo  3) apunta qué hay que devolver al salir
scoreboard players set #pok go.tmp 0
$execute positioned $(bx) $(by) $(bz) positioned ~4 ~4 ~4 store success score #pok go.tmp run function gameover:mem/photo/take {name:"gameover:now_$(pid)"}
execute unless score #pok go.tmp matches 1 run return 0
scoreboard players set #pok go.tmp 0
$execute store success score #pok go.tmp run place template $(name) $(bx) $(by) $(bz)
$execute if score #pok go.tmp matches 1 run data modify storage gameover:mem p$(pid).restore set value {name:"gameover:now_$(pid)",bx:$(bx),by:$(by),bz:$(bz),dim:"$(dim)"}
