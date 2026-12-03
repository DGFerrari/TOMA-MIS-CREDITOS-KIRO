# Fase 5 -> 6: el jugador ha pulsado shift. Abrir el menú final (dialog)
function gameover:menu/reopen

# Respaldo por si el menú no se abre: botón en el chat
tellraw @a[tag=go.aud] ["",{text:"\n   "},{text:"[ REAPARECER ]",color:"green",bold:true,click_event:{action:"run_command",command:"trigger go.respawn"},hover_event:{action:"show_text",value:{text:"Volver al overworld",color:"gray"}}},{text:"\n"}]
