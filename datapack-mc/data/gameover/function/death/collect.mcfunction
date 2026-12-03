# Ejecutado como el jugador que acaba de morir. Construye storage gameover:tmp d:
#   name, cause, life, deaths, n, list [{key,icon,who,time...}], buttons [filas del menú],
#   title/tcolor (GAME OVER o victoria), mtitle (título del menú)
# y lo guarda en gameover:ach p<id>. El borrado de logros se hace al final del tick (ach/reset).
data remove storage gameover:tmp d
data modify storage gameover:tmp d.name set value "Jugador"
data modify storage gameover:tmp d.name set from storage gameover:tmp name

# Logros de la partida (registro compartido: quién y cuándo)
data modify storage gameover:tmp d.list set value []
data modify storage gameover:tmp d.list set from storage gameover:log list
scoreboard players set #achn go.tmp 0
execute store result score #achn go.tmp run data get storage gameover:log list
scoreboard players operation @s go.achn = #achn go.tmp
execute store result storage gameover:tmp d.n int 1 run scoreboard players get #achn go.tmp

# Porcentaje sobre los 126 logros (con un decimal)
scoreboard players operation #pc go.tmp = #achn go.tmp
scoreboard players operation #pc go.tmp *= #1000 go.tmp
scoreboard players operation #pc go.tmp /= #total go.tmp
scoreboard players operation #pd go.tmp = #pc go.tmp
scoreboard players operation #pd go.tmp %= #10 go.tmp
scoreboard players operation #pc go.tmp /= #10 go.tmp
execute store result storage gameover:tmp d.pi int 1 run scoreboard players get #pc go.tmp
execute store result storage gameover:tmp d.pd int 1 run scoreboard players get #pd go.tmp
# Barra global de 20 segmentos
scoreboard players operation #gf go.tmp = #achn go.tmp
scoreboard players operation #gf go.tmp *= #20 go.tmp
scoreboard players operation #gf go.tmp /= #total go.tmp
execute if score #gf go.tmp matches 21.. run scoreboard players set #gf go.tmp 20
scoreboard players set #ge go.tmp 20
scoreboard players operation #ge go.tmp -= #gf go.tmp
execute store result storage gameover:tmp d.gf int 1 run scoreboard players get #gf go.tmp
execute store result storage gameover:tmp d.ge int 1 run scoreboard players get #ge go.tmp
function gameover:death/gbar with storage gameover:tmp d

# Textos de la pantalla final
data modify storage gameover:tmp d.title set value "GAME OVER"
data modify storage gameover:tmp d.tcolor set value "dark_red"
data modify storage gameover:tmp d.mtitle set value {text:"☠  GAME OVER  ☠",color:"dark_red",bold:true}
execute if score @s go.kind matches 10 run data modify storage gameover:tmp d.title set value "¡LO CONSEGUISTEIS!"
execute if score @s go.kind matches 10 run data modify storage gameover:tmp d.tcolor set value "gold"
execute if score @s go.kind matches 10 run data modify storage gameover:tmp d.mtitle set value {text:"★  ¡VICTORIA!  ★",color:"gold",bold:true}

# Causa según el tipo de muerte
data modify storage gameover:tmp d.cause set value "Has muerto..."
execute if score @s go.kind matches 1 run data modify storage gameover:tmp d.cause set value "Se estampó contra el suelo"
execute if score @s go.kind matches 2 run data modify storage gameover:tmp d.cause set value "Lo acribillaron a flechazos"
execute if score @s go.kind matches 3 run data modify storage gameover:tmp d.cause set value "Lo molieron a golpes"
execute if score @s go.kind matches 4 run data modify storage gameover:tmp d.cause set value "Saltó por los aires"
execute if score @s go.kind matches 5 run data modify storage gameover:tmp d.cause set value "Ardió hasta las cenizas"
execute if score @s go.kind matches 6 run data modify storage gameover:tmp d.cause set value "Se quedó sin aire"
execute if score @s go.kind matches 7 run data modify storage gameover:tmp d.cause set value "Sucumbió a la magia oscura"
execute if score @s go.kind matches 8 run data modify storage gameover:tmp d.cause set value "Cayó al vacío"
execute if score @s go.kind matches 9 run data modify storage gameover:tmp d.cause set value "Murió congelado"
execute if score @s go.kind matches 10 run data modify storage gameover:tmp d.cause set value "Completasteis todos los logros del juego"

# Tiempo vivo y muertes
scoreboard players operation #ticks go.tmp = @s go.lastlife
function gameover:timer/format
data modify storage gameover:tmp d.life set from storage gameover:tmp fmt.str
execute store result storage gameover:tmp d.deaths int 1 run scoreboard players get @s go.dcount
# Victoria: tiempo de partida que costó completar todos los logros
data modify storage gameover:tmp d.ttime set value "?"
execute if score @s go.kind matches 10 run scoreboard players operation #ticks go.tmp = #run go.tmp
execute if score @s go.kind matches 10 run function gameover:timer/format
execute if score @s go.kind matches 10 run data modify storage gameover:tmp d.ttime set from storage gameover:tmp fmt.str

# Menú final: cabecera + mosaico por apartados (body) y filas por apartados (buttons)
function gameover:death/head with storage gameover:tmp d
data modify storage gameover:tmp d.buttons set value []
function gameover:death/section {cat:"story",name:"Minecraft",total:16,color:"green"}
function gameover:death/section {cat:"nether",name:"Nether",total:23,color:"red"}
function gameover:death/section {cat:"end",name:"El End",total:9,color:"light_purple"}
function gameover:death/section {cat:"adventure",name:"Aventura",total:47,color:"gold"}
function gameover:death/section {cat:"husbandry",name:"Agricultura",total:31,color:"aqua"}
execute unless data storage gameover:tmp d.buttons[0] run data modify storage gameover:tmp d.buttons set value [{width:400,label:{text:"Ningún logro. Ni uno solo.",color:"gray",italic:true}}]

execute store result storage gameover:tmp d.id int 1 run scoreboard players get @s go.id
function gameover:death/save with storage gameover:tmp d

# Borrar logros al final del tick (así todos los que mueran a la vez guardan la lista completa)
scoreboard players set #doreset go.tmp 1
