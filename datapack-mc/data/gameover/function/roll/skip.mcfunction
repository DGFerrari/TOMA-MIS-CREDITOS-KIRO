# Saltar el Staff Roll: corta la canción y va al plano final (3 s con el tiempo total) -> esperar shift -> menú
stopsound @a[tag=go.aud] record
scoreboard players set @s go.skip 0
tag @s add go.rskip
title @a[tag=go.aud] clear
execute unless entity @s[tag=go.rfin] run function gameover:roll/final_start
scoreboard players set @s go.pt 4082
tellraw @a[tag=go.aud] ["",{text:"[Game Over] ",color:"dark_red",bold:true},{text:"Staff Roll saltado.",color:"gray",bold:false}]
