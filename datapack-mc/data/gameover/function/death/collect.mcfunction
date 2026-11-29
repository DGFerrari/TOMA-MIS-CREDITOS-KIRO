# Ejecutado como el jugador que acaba de morir. Construye storage gameover:tmp d:
#   name, cause, life, deaths, n (nº de logros), list [{key,icon}], text [componentes para el menú]
# y lo guarda en gameover:ach p<id>. Después borra los logros de todos (son compartidos).
data remove storage gameover:tmp d
data modify storage gameover:tmp d.list set value []
data modify storage gameover:tmp d.text set value []
data modify storage gameover:tmp d.name set value "Jugador"
data modify storage gameover:tmp d.name set from storage gameover:tmp name

# Logros que tenía
scoreboard players set #achn go.tmp 0
function gameover:ach/scan
scoreboard players operation @s go.achn = #achn go.tmp
execute store result storage gameover:tmp d.n int 1 run scoreboard players get #achn go.tmp
execute if score #achn go.tmp matches 0 run data modify storage gameover:tmp d.text set value [{text:"Ninguno. Ni uno solo.",color:"gray",italic:true}]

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

# Tiempo vivo y muertes
scoreboard players operation #ticks go.tmp = @s go.lastlife
function gameover:timer/format
data modify storage gameover:tmp d.life set from storage gameover:tmp fmt.str
execute store result storage gameover:tmp d.deaths int 1 run scoreboard players get @s go.dcount

execute store result storage gameover:tmp d.id int 1 run scoreboard players get @s go.id
function gameover:death/save with storage gameover:tmp d

function gameover:ach/reset
