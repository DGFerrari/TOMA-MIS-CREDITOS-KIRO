# Muerto a la vez que el protagonista (o arrastrado por él): verá su cinemática en espectador.
# No suma muerte: la muerte es del protagonista.
scoreboard players reset @s go.deaths
execute unless score @s go.id matches 1.. store result score @s go.id run scoreboard players add #next go.id 1
tag @s add go.in_cine
tag @s add go.watch
scoreboard players add @s go.life 0
scoreboard players operation @s go.lastlife = @s go.life

tag @s remove go.gm.adventure
tag @s remove go.gm.creative
execute if entity @s[gamemode=adventure] run tag @s add go.gm.adventure
execute if entity @s[gamemode=creative] run tag @s add go.gm.creative
function gameover:util/save_respawn
gamemode spectator @s

scoreboard players set @s go.respawn 0
scoreboard players enable @s go.respawn
scoreboard players set @s go.skip 0
scoreboard players enable @s go.skip
scoreboard players set @s go.mem 0
scoreboard players enable @s go.mem
execute unless score #win go.tmp matches 1 run effect give @s minecraft:darkness 8 0 true

# Junto al protagonista (la cámara se engancha en share/follow)
tp @s @a[tag=go.in_cine,tag=!go.watch,limit=1]
