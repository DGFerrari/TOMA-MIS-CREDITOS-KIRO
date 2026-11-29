# ¡Todos los logros! Matar a todos para ver la cinemática de victoria
scoreboard players set #win go.tmp 1
tellraw @a ["",{text:"\n🏆 ",color:"gold"},{text:"¡TODOS LOS LOGROS COMPLETADOS!",color:"gold",bold:true},{text:"\n",color:"gold"}]
kill @a[tag=!go.in_cine]
