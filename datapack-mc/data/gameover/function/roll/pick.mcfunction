# Reparto uniforme (Bresenham): de #rm elementos se quedan #rnn
execute unless data storage gameover:tmp rall[0] run return 0
scoreboard players operation #racc go.tmp += #rnn go.tmp
execute if score #racc go.tmp >= #rm go.tmp run data modify storage gameover:tmp rsel append from storage gameover:tmp rall[0]
execute if score #racc go.tmp >= #rm go.tmp run scoreboard players operation #racc go.tmp -= #rm go.tmp
data remove storage gameover:tmp rall[0]
function gameover:roll/pick
