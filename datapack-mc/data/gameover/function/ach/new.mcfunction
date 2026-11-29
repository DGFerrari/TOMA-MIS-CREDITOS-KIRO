# Macro: $(i) $(snd) $(adv) $(key) $(desc) $(icon) $(atlas) $(sprite)
# Ejecutado como el PRIMER jugador que consigue el logro, en su posición.
# $(snd) = 0 en los logros de desafío (Minecraft ya pone su música; el pack no suena encima)
$scoreboard players set #a$(i) go.got 1
$scoreboard players set #snd go.tmp $(snd)
# Logros compartidos: se le da a todos
$advancement grant @a only $(adv)

# Quién y cuándo (tiempo de partida hh:mm:ss)
function gameover:util/ensure_name
scoreboard players operation #ticks go.tmp = #run go.tmp
function gameover:timer/format

$data modify storage gameover:tmp e set value {cat:"$(cat)",key:"$(key)",desc:"$(desc)",icon:"$(icon)",atlas:"$(atlas)",sprite:"$(sprite)",who:"?",time:"?"}
data modify storage gameover:tmp e.who set from storage gameover:tmp name
data modify storage gameover:tmp e.time set from storage gameover:tmp fmt.str
$data modify storage gameover:tmp e.color set from storage gameover:const color.$(cat)
# #silent 1 = logros que ya se tenían al instalar el pack; #silent 2 = comando de prueba (sin avisos)
execute if score #silent go.tmp matches 1 run data modify storage gameover:tmp e.time set value "antes"

# Nº del logro en el registro (1, 2, 3...) para el botón del menú
scoreboard players operation #ix go.tmp = #logn go.tmp
scoreboard players add #ix go.tmp 1
execute store result storage gameover:tmp e.idx int 1 run scoreboard players get #ix go.tmp

# Recuerdo: dónde estaba y qué llevaba (no en los logros que ya se tenían antes del pack)
execute unless score #silent go.tmp matches 1 run function gameover:mem/capture

data modify storage gameover:log list append from storage gameover:tmp e
function gameover:ach/mkbutton with storage gameover:tmp e
scoreboard players add #logn go.tmp 1

execute unless score #silent go.tmp matches 1.. run function gameover:ach/announce with storage gameover:tmp e
