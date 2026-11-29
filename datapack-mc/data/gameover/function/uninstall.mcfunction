# /function gameover:uninstall  -> luego /datapack disable "file/<nombre>"
execute as @a[tag=go.in_cine] run function gameover:cine/end
kill @e[tag=go.scene]
gamerule immediate_respawn false
scoreboard objectives remove go.deaths
scoreboard objectives remove go.timer
scoreboard objectives remove go.id
scoreboard objectives remove go.tmp
scoreboard objectives remove go.life
scoreboard objectives remove go.lastlife
scoreboard objectives remove go.dcount
scoreboard objectives remove go.achn
scoreboard objectives remove go.car
scoreboard objectives remove go.mt
scoreboard objectives remove go.side
scoreboard objectives remove go.dtype
scoreboard objectives remove go.dtime
scoreboard objectives remove go.dkind
scoreboard objectives remove go.kind
scoreboard objectives remove go.bh
scoreboard objectives remove go.shake
scoreboard objectives remove go.respawn
data remove storage gameover:tmp rs
data remove storage gameover:tmp rsid
data remove storage gameover:tmp death
data remove storage gameover:tmp cam
data remove storage gameover:tmp body
data remove storage gameover:tmp fmt
data remove storage gameover:tmp hud
data remove storage gameover:tmp sum
tellraw @a [{text:"[Game Over] ",color:"dark_red",bold:true},{text:"Desinstalado. Ya puedes desactivar el datapack.",color:"gray",bold:false}]
