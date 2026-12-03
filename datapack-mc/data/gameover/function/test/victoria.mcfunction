# /function gameover:test/victoria
# Concede todos los logros (registrados en silencio, con recuerdo aquí mismo). En 0.5 s salta la victoria:
# choque de manos + Staff Roll. Necesita el resource pack "Game Over - Música" activado para oír la canción.
advancement grant @s everything
scoreboard players set #silent go.tmp 2
function gameover:ach/detect
scoreboard players set #silent go.tmp 0
tellraw @s ["",{text:"[Game Over] ",color:"dark_red",bold:true},{text:"Todos los logros concedidos. La victoria empieza en un momento.",color:"gray",bold:false}]
