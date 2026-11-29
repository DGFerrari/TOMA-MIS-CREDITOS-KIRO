# Se ejecuta al final del tick en que alguien murió (después de que TODOS los muertos
# hayan guardado su resumen). Los logros son compartidos: se borran los de todos.
advancement revoke @a from minecraft:story/root
advancement revoke @a from minecraft:nether/root
advancement revoke @a from minecraft:end/root
advancement revoke @a from minecraft:adventure/root
advancement revoke @a from minecraft:husbandry/root

scoreboard objectives remove go.got
scoreboard objectives add go.got dummy
data modify storage gameover:log list set value []
data remove storage gameover:log buttons
data remove storage gameover:log m
data remove storage gameover:log b
scoreboard players set #logn go.tmp 0
scoreboard players set #run go.tmp 0
scoreboard players set #doreset go.tmp 0
scoreboard players reset #win go.tmp
