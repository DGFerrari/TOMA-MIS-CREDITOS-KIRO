# Logro sin recuerdo (conseguido antes de instalar el pack o con una versión anterior)
tellraw @s ["",{text:"[Recuerdos] ",color:"light_purple",bold:true},{text:"Este logro no tiene recuerdo guardado: se consiguió antes de que el pack los registrara.",color:"gray",bold:false}]
playsound minecraft:entity.villager.no master @s ~ ~ ~ 1 1
function gameover:menu/reopen
