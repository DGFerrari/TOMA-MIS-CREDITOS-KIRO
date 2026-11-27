# Marca con go.mine las entidades de escena que pertenecen al jugador que ejecuta (@s)
scoreboard players operation #cur go.id = @s go.id
tag @e[tag=go.mine] remove go.mine
execute as @e[tag=go.scene] if score @s go.id = #cur go.id run tag @s add go.mine
