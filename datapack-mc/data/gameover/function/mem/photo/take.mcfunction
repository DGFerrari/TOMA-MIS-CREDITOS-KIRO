# Macro: $(name). En el bloque central del cubo. Guarda el cubo 9x9x9 con un bloque de estructuras
# que se pone y se quita en el mismo tick (no se llega a ver). Necesita 2 bloques de aire encima o debajo.
$execute if block ~ ~5 ~ #minecraft:air if block ~ ~6 ~ #minecraft:air run return run function gameover:mem/photo/sb_up {name:"$(name)"}
$execute if block ~ ~-5 ~ #minecraft:air if block ~ ~-6 ~ #minecraft:air run return run function gameover:mem/photo/sb_down {name:"$(name)"}
return fail
