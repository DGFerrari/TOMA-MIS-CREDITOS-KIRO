# El daño del vacío empieza 64 bloques por debajo del mínimo del mundo
# (overworld -128, nether/end -64). Ponemos la escena 56 bloques por encima de ese límite.
data modify storage gameover:tmp death.y set value -8.0d
execute if data storage gameover:tmp death{dim:"minecraft:overworld"} run data modify storage gameover:tmp death.y set value -72.0d
