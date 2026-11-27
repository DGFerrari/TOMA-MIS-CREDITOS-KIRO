# Objetivos
scoreboard objectives add go.deaths deathCount
scoreboard objectives add go.timer dummy
scoreboard objectives add go.id dummy
scoreboard objectives add go.tmp dummy

# Constantes
scoreboard players set #20 go.tmp 20
scoreboard players set #2 go.tmp 2
scoreboard players set #12 go.tmp 12

# Sin pantalla de muerte: la cinemática la sustituye
gamerule immediate_respawn true

tellraw @a [{text:"[Game Over] ",color:"dark_red",bold:true},{text:"Datapack cargado.",color:"gray",bold:false}]
