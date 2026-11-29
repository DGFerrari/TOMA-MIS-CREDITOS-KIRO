# Macro: $(key) clave de traducción del título, $(icon) item del icono
$data modify storage gameover:tmp d.list append value {key:"$(key)",icon:"$(icon)"}
$data modify storage gameover:tmp d.text append value {text:"✔ ",color:"green",extra:[{translate:"$(key)",color:"yellow"},{text:"    "}]}
scoreboard players add #achn go.tmp 1
