# Fase 4 -> 5: esperar a que el jugador pulse shift
scoreboard players set @s go.pt 0
scoreboard players set @s go.ph 5
scoreboard players set @s go.respawn 0
scoreboard players enable @s go.respawn
# Enganche limpio a la cámara justo antes de empezar a vigilar el shift
spectate
spectate @e[tag=go.cam,tag=go.mine,limit=1] @s
function gameover:cine/prompt
tellraw @a[tag=go.aud] ["",{text:"\n   "},{text:"[ CONTINUAR ]",color:"green",bold:true,click_event:{action:"run_command",command:"trigger go.respawn"},hover_event:{action:"show_text",value:{text:"Por si el shift no responde",color:"gray"}}},{text:"\n"}]
