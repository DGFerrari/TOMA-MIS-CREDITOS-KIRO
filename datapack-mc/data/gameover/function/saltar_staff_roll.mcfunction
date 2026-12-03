# /function gameover:saltar_staff_roll  -> salta el Staff Roll de todos los jugadores que lo estén viendo
execute unless entity @a[tag=go.in_cine,scores={go.ph=9}] run return run tellraw @s ["",{text:"[Game Over] ",color:"dark_red",bold:true},{text:"No hay ningún Staff Roll en marcha.",color:"gray",bold:false}]
execute as @a[tag=go.in_cine,tag=!go.watch,scores={go.ph=9}] run function gameover:roll/skip
