# Macro: $(title) $(tcolor) $(cause) $(life) $(n) $(deaths) $(name). Pantalla GAME OVER / victoria.
$title @s subtitle {text:"$(cause)",color:"gray",italic:true}
$title @s title {text:"$(title)",color:"$(tcolor)",bold:true}
$title @s actionbar ["",{text:"Tiempo vivo ",color:"gray"},{text:"$(life)",color:"green"},{text:"   |   Logros ",color:"gray"},{text:"$(n)",color:"gold"},{text:"   |   Muertes ",color:"gray"},{text:"$(deaths)",color:"red"}]
$tellraw @s ["",{text:"☠ ",color:"$(tcolor)"},{text:"$(name): ",color:"$(tcolor)",bold:true},{text:"$(cause)",color:"$(tcolor)"},{text:"\n   Tiempo vivo: ",color:"gray"},{text:"$(life)",color:"green"},{text:"\n   Logros: ",color:"gray"},{text:"$(n)",color:"gold"},{text:"\n   Muertes: ",color:"gray"},{text:"$(deaths)",color:"red"}]
