# Saltar el Staff Roll: corta la canción y va al plano final (3 s con el tiempo total) -> esperar shift -> menú
stopsound @s record gameover:staff_roll
scoreboard players set @s go.skip 0
title @s clear
execute unless entity @s[tag=go.rfin] run function gameover:roll/final_start
scoreboard players set @s go.pt 4082
tellraw @s ["",{text:"[Game Over] ",color:"dark_red",bold:true},{text:"Staff Roll saltado.",color:"gray",bold:false}]
