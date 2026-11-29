# Victoria: tu cuerpo a la izquierda mirando al este y tu compañero a la derecha mirando al oeste
execute as @e[tag=go.body,tag=go.mine,limit=1] at @e[tag=go.pivot,tag=go.mine,limit=1] run tp @s ~-2 ~ ~ -90 0
data merge entity @e[tag=go.body,tag=go.mine,limit=1] {Invulnerable:1b}

# Compañero: otro jugador conectado (si no hay, un mannequin genérico)
function gameover:scene/spawn_mannequin
tag @e[tag=go.new] add go.partner
execute as @e[tag=go.partner,tag=go.new,limit=1] at @e[tag=go.pivot,tag=go.mine,limit=1] run tp @s ~2 ~ ~ 90 0
data merge entity @e[tag=go.partner,tag=go.new,limit=1] {Invulnerable:1b}
data modify entity @e[tag=go.partner,tag=go.new,limit=1] profile set value "Steve"

tag @s add go.self
data remove storage gameover:tmp name
execute as @a[tag=!go.self,limit=1] at @s run function gameover:util/ensure_name
tag @s remove go.self
execute if data storage gameover:tmp name run data modify entity @e[tag=go.partner,tag=go.new,limit=1] profile set from storage gameover:tmp name
tag @e[tag=go.new] remove go.new
