# Macro: $(type). Crea un actor del recuerdo (escondido arriba; la reproducción lo coloca)
$summon $(type) ~ ~300 ~ {Tags:["go.scene","go.memx","go.mact","go.mnew","go.new"],NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,NoGravity:1b}
execute if data storage gameover:tmp a1.nbt run data modify entity @e[tag=go.mnew,limit=1] {} merge from storage gameover:tmp a1.nbt
data merge entity @e[tag=go.mnew,limit=1] {NoAI:1b,Silent:1b,Invulnerable:1b,PersistenceRequired:1b,NoGravity:1b}
scoreboard players operation @e[tag=go.mnew,limit=1] go.ai = #ai go.tmp
execute if data storage gameover:tmp a1.last{fire:1b} run data modify entity @e[tag=go.mnew,limit=1] HasVisualFire set value 1b
execute if data storage gameover:tmp a1.last{fight:1b} run tag @e[tag=go.mnew,limit=1] add go.mfight
execute if data storage gameover:tmp a1.last{ride:1b} run tag @e[tag=go.mnew,limit=1] add go.mveh
tag @e[tag=go.mnew] remove go.mnew
