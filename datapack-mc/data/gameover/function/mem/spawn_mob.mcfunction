# Macro: $(type) $(dx) $(dy) $(dz) $(yaw) $(pitch). Un mob del recuerdo, congelado tal como estaba.
$summon $(type) ~$(dx) ~$(dy) ~$(dz) {Tags:["go.scene","go.memx","go.mmob","go.mnew","go.new"],NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,NoGravity:1b}
data modify entity @e[tag=go.mnew,limit=1] {} merge from storage gameover:tmp m1.nbt
data merge entity @e[tag=go.mnew,limit=1] {NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,NoGravity:1b}
$tp @e[tag=go.mnew,limit=1] ~$(dx) ~$(dy) ~$(dz) $(yaw) $(pitch)
execute if data storage gameover:tmp m1{fire:1b} run data modify entity @e[tag=go.mnew,limit=1] HasVisualFire set value 1b
execute if data storage gameover:tmp m1{fight:1b} run tag @e[tag=go.mnew,limit=1] add go.mfight
execute if data storage gameover:tmp m1{ride:1b} run tag @e[tag=go.mnew,limit=1] add go.mveh
tag @e[tag=go.mnew,limit=1] add go.mvis
tag @e[tag=go.mnew] remove go.mnew
