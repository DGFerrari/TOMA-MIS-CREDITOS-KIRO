# Entrada: #ticks go.tmp  ->  Salida: storage gameover:tmp fmt.str = "hh:mm:ss"
scoreboard players operation #ts go.tmp = #ticks go.tmp
scoreboard players operation #ts go.tmp /= #20 go.tmp
scoreboard players operation #th go.tmp = #ts go.tmp
scoreboard players operation #th go.tmp /= #3600 go.tmp
scoreboard players operation #tm go.tmp = #ts go.tmp
scoreboard players operation #tm go.tmp /= #60 go.tmp
scoreboard players operation #tm go.tmp %= #60 go.tmp
scoreboard players operation #ts go.tmp %= #60 go.tmp

execute store result storage gameover:tmp fmt.h int 1 run scoreboard players get #th go.tmp
execute store result storage gameover:tmp fmt.m int 1 run scoreboard players get #tm go.tmp
execute store result storage gameover:tmp fmt.s int 1 run scoreboard players get #ts go.tmp

# Ceros a la izquierda
data modify storage gameover:tmp fmt.h0 set value ""
data modify storage gameover:tmp fmt.m0 set value ""
data modify storage gameover:tmp fmt.s0 set value ""
execute if score #th go.tmp matches ..9 run data modify storage gameover:tmp fmt.h0 set value "0"
execute if score #tm go.tmp matches ..9 run data modify storage gameover:tmp fmt.m0 set value "0"
execute if score #ts go.tmp matches ..9 run data modify storage gameover:tmp fmt.s0 set value "0"

function gameover:timer/format_str with storage gameover:tmp fmt
