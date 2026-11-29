# Fin del carrusel: abrir el menú de reaparecer (dialog)
tag @s add go.menu
scoreboard players set @s go.mt 0
function gameover:death/load
function gameover:menu/show with storage gameover:tmp sum
playsound minecraft:block.amethyst_block.chime master @s ~ ~ ~ 1 0.8

# Respaldo por si el menú no se abre: botón en el chat
tellraw @s ["",{text:"\n   "},{text:"[ REAPARECER ]",color:"green",bold:true,click_event:{action:"run_command",command:"trigger go.respawn"},hover_event:{action:"show_text",value:{text:"Volver al overworld",color:"gray"}}},{text:"\n"}]
