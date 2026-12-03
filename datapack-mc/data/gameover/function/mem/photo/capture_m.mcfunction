# Macro: $(n) número de foto, $(bx) $(by) $(bz) esquina del cubo
scoreboard players set #pok go.tmp 0
$execute align xyz store success score #pok go.tmp run function gameover:mem/photo/take {name:"gameover:mem_$(n)"}
$execute if score #pok go.tmp matches 1 run data modify storage gameover:tmp e.mem.ph set value {name:"gameover:mem_$(n)",bx:$(bx),by:$(by),bz:$(bz)}
