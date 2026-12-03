# Ejecutado como un espectador desde el tick del protagonista (go.mine = entidades del protagonista).
# #t, #lph, #lmt, #lfin = estado del protagonista.

# Sus botones del chat/menú los "pulsa" el protagonista
execute if score @s go.respawn matches 1.. run scoreboard players set @a[tag=go.in_cine,tag=!go.watch] go.respawn 1
execute if score @s go.skip matches 1.. run scoreboard players set @a[tag=go.in_cine,tag=!go.watch] go.skip 1
execute if score @s go.mem matches 1.. run scoreboard players operation @a[tag=go.in_cine,tag=!go.watch] go.mem = @s go.mem
scoreboard players set @s go.respawn 0
scoreboard players enable @s go.respawn
scoreboard players set @s go.skip 0
scoreboard players enable @s go.skip
scoreboard players set @s go.mem 0
scoreboard players enable @s go.mem

# Re-enganche (por si el cliente aún no conocía la cámara)
execute if score #t go.tmp matches 3 run spectate
execute if score #t go.tmp matches 8 run spectate
execute if score #t go.tmp matches 20 run spectate
execute if score #t go.tmp matches 45 run spectate
execute if score #lmt go.tmp matches 7 run spectate

# Misma cámara que el protagonista
execute if score #lph go.tmp matches 7 if entity @e[tag=go.mcam,tag=go.mine] run return run spectate @e[tag=go.mcam,tag=go.mine,limit=1] @s
execute if score #lph go.tmp matches 7..8 run return 0
execute if score #lph go.tmp matches 9 if score #lfin go.tmp matches 0 if entity @e[tag=go.mcam,tag=go.mine] run return run spectate @e[tag=go.mcam,tag=go.mine,limit=1] @s
execute if score #lph go.tmp matches 9 if score #lfin go.tmp matches 0 run return 0
execute if entity @e[tag=go.cam,tag=go.mine] run spectate @e[tag=go.cam,tag=go.mine,limit=1] @s
