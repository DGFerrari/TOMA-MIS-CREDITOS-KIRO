# Macro: $(cat) $(name) $(total) $(color). Añade un apartado al menú final:
#  - mosaico (d.body[2]): "Nombre  ██████░░░░  x/total" y debajo sus iconos
#  - filas (d.buttons): una por logro
data remove storage gameover:tmp sec
$data modify storage gameover:tmp sec set value {name:"$(name)",total:$(total),color:"$(color)",c:0}
$execute store result score #sc go.tmp run data get storage gameover:log m.$(cat)
$scoreboard players set #st go.tmp $(total)
execute store result storage gameover:tmp sec.c int 1 run scoreboard players get #sc go.tmp
execute if score #sc go.tmp matches 0 run data modify storage gameover:tmp sec.color set value "dark_gray"

# Barra de 10 segmentos
scoreboard players operation #sf go.tmp = #sc go.tmp
scoreboard players operation #sf go.tmp *= #10 go.tmp
scoreboard players operation #sf go.tmp /= #st go.tmp
scoreboard players set #se go.tmp 10
scoreboard players operation #se go.tmp -= #sf go.tmp
execute store result storage gameover:tmp sec.f int 1 run scoreboard players get #sf go.tmp
execute store result storage gameover:tmp sec.e int 1 run scoreboard players get #se go.tmp
function gameover:death/bar with storage gameover:tmp sec

# Salto de línea entre apartados (no antes del primero)
execute if data storage gameover:tmp d.body[2].contents[1] run data modify storage gameover:tmp d.body[2].contents append value "\n"
# Porcentaje del apartado
scoreboard players operation #sp go.tmp = #sc go.tmp
scoreboard players operation #sp go.tmp *= #100 go.tmp
scoreboard players operation #sp go.tmp /= #st go.tmp
execute store result storage gameover:tmp sec.p int 1 run scoreboard players get #sp go.tmp
function gameover:death/section_m with storage gameover:tmp sec

$data modify storage gameover:tmp d.buttons append from storage gameover:log b.$(cat)[]
