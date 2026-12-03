# Flecha real que vuela hacia el pecho del cuerpo (el cuerpo mira al norte, -Z)
playsound minecraft:entity.arrow.shoot master @a[tag=go.aud] ~ ~ ~ 1 0.9
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run summon minecraft:arrow ~ ~1.15 ~-3.5 {Tags:["go.scene","go.new"],Motion:[0.0d,0.0d,2.2d],NoGravity:1b,pickup:0b,damage:0.5d,crit:1b}
scoreboard players operation @e[tag=go.new] go.id = @s go.id
tag @e[tag=go.new] add go.mine
tag @e[tag=go.new] remove go.new
