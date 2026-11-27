# /function gameover:uninstall  -> luego /datapack disable "file/<nombre>"
execute as @a[tag=go.in_cine] run function gameover:cine/end
kill @e[tag=go.scene]
gamerule immediate_respawn false
scoreboard objectives remove go.deaths
scoreboard objectives remove go.timer
scoreboard objectives remove go.id
scoreboard objectives remove go.tmp
data remove storage gameover:tmp death
data remove storage gameover:tmp cam
tellraw @a [{text:"[Game Over] ",color:"dark_red",bold:true},{text:"Desinstalado. Ya puedes desactivar el datapack.",color:"gray",bold:false}]
