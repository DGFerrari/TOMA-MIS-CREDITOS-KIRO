execute unless data storage gameover:tmp rsrc[0] run return 0
execute if data storage gameover:tmp rsrc[0].mem.dim run data modify storage gameover:tmp rall append from storage gameover:tmp rsrc[0]
data remove storage gameover:tmp rsrc[0]
function gameover:roll/filter
