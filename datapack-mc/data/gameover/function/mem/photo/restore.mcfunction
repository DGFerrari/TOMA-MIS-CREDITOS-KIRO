# Macro: $(id). Si hay una foto puesta, devuelve la zona a como estaba
$execute unless data storage gameover:mem p$(id).restore run return 0
$data modify storage gameover:tmp rs2 set from storage gameover:mem p$(id).restore
$data remove storage gameover:mem p$(id).restore
function gameover:mem/photo/restore_m with storage gameover:tmp rs2
