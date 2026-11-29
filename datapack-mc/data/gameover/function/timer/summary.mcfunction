# Macro: $(cause) $(life) $(n) $(deaths) $(name). Resumen al morir (pantalla GAME OVER).
$title @s subtitle {text:"$(cause)",color:"gray",italic:true}
title @s title {text:"GAME OVER",color:"dark_red",bold:true}
$title @s actionbar ["",{text:"Tiempo vivo ",color:"gray"},{text:"$(life)",color:"green"},{text:"   |   Logros ",color:"gray"},{text:"$(n)",color:"gold"},{text:"   |   Muertes ",color:"gray"},{text:"$(deaths)",color:"red"}]
$tellraw @s ["",{text:"☠ ",color:"dark_red"},{text:"$(name): ",color:"red",bold:true},{text:"$(cause)",color:"red"},{text:"\n   Tiempo vivo: ",color:"gray"},{text:"$(life)",color:"green"},{text:"\n   Logros perdidos: ",color:"gray"},{text:"$(n)",color:"gold"},{text:"\n   Muertes: ",color:"gray"},{text:"$(deaths)",color:"red"}]
