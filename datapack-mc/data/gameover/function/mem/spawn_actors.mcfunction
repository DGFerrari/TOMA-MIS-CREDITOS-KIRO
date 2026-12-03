execute unless data storage gameover:tmp alist[0] run return 0
data modify storage gameover:tmp a1 set from storage gameover:tmp alist[0]
data remove storage gameover:tmp alist[0]
function gameover:mem/spawn_actor with storage gameover:tmp a1
scoreboard players add #ai go.tmp 1
function gameover:mem/spawn_actors
