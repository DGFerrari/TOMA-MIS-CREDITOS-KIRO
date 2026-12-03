execute unless data storage gameover:tmp abm[0] run return 0
data modify storage gameover:tmp ent set from storage gameover:tmp abm[0]
data remove storage gameover:tmp abm[0]
function gameover:mem/actor_add with storage gameover:tmp ent
function gameover:mem/actors_ents
