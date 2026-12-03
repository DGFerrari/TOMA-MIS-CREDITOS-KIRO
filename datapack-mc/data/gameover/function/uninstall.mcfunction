# /function gameover:uninstall  -> luego /datapack disable "file/<nombre>"
execute as @a[tag=go.in_cine,tag=!go.watch] run function gameover:cine/end
execute as @a[tag=go.watch] run function gameover:share/end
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
scoreboard objectives remove go.got
scoreboard objectives remove go.ph
scoreboard objectives remove go.pt
scoreboard objectives remove go.cd
scoreboard objectives remove go.ch
scoreboard objectives remove go.cpi
scoreboard objectives remove go.mem
scoreboard objectives remove go.mf
scoreboard objectives remove go.ai
scoreboard objectives remove go.rn
scoreboard objectives remove go.rl
scoreboard objectives remove go.skip
data remove storage gameover:hist p1
data remove storage gameover:hist p2
data remove storage gameover:roll p1
data remove storage gameover:roll p2
scoreboard objectives remove go.dmg
scoreboard objectives remove go.atk
scoreboard objectives remove go.lx
scoreboard objectives remove go.ly
scoreboard objectives remove go.lz
scoreboard objectives remove go.clh
scoreboard objectives remove go.cys
data remove storage gameover:mem p1
data remove storage gameover:mem p2
data remove storage gameover:log m
data remove storage gameover:log v
data remove storage gameover:const color
data remove storage gameover:const bar
data remove storage gameover:const bar20
data remove storage gameover:log b
scoreboard objectives remove go.cx
scoreboard objectives remove go.tx
scoreboard objectives remove go.cw
data remove storage gameover:log list
data remove storage gameover:log buttons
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
