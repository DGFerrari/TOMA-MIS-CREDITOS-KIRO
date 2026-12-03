# Ejecutado como un marker en la esquina del cubo: guarda sus coordenadas enteras y desaparece
execute store result storage gameover:tmp phc.bx int 1 run data get entity @s Pos[0]
execute store result storage gameover:tmp phc.by int 1 run data get entity @s Pos[1]
execute store result storage gameover:tmp phc.bz int 1 run data get entity @s Pos[2]
kill @s
