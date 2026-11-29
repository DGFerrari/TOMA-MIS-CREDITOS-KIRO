# Objetivos
scoreboard objectives add go.deaths deathCount
scoreboard objectives add go.timer dummy
scoreboard objectives add go.id dummy
scoreboard objectives add go.tmp dummy

# Contador de tiempo
#  go.life     = ticks vivo desde la última reaparición (se reinicia al reaparecer)
#  go.lastlife = copia de go.life en el momento de morir
#  go.dcount   = muertes totales de cada jugador
scoreboard objectives add go.life dummy
scoreboard objectives add go.lastlife dummy
scoreboard objectives add go.dcount dummy
# (versiones anteriores tenían un contador de tiempo total)
scoreboard objectives remove go.play

# Logros: go.achn = nº de logros al morir, go.car = posición del carrusel
scoreboard objectives add go.achn dummy
scoreboard objectives add go.car dummy
# go.mt = ticks esperando en el menú de reaparecer
scoreboard objectives add go.mt dummy

# Scoreboard lateral (derecha): cabeza + nombre | tiempo vivo ☠ muertes
# Se recrea en cada carga para limpiar líneas antiguas.
scoreboard objectives remove go.side
scoreboard objectives add go.side dummy ["",{text:"⏱ Tiempo vivo ",color:"yellow",bold:true},{text:"☠",color:"dark_red",bold:true}]
scoreboard objectives setdisplay sidebar go.side

# Tipo de muerte
#  go.dtype = tipo del último daño recibido, go.dtime = cuándo (#now)
#  go.dkind = tipo del golpe que mató (fijado en el mismo tick de la muerte)
#  go.kind  = tipo usado por la cinemática en curso
scoreboard objectives add go.dtype dummy
scoreboard objectives add go.dtime dummy
scoreboard objectives add go.dkind dummy
scoreboard objectives add go.kind dummy

# Animación: altura del cuerpo (centésimas) y temblor de cámara (ticks)
scoreboard objectives add go.bh dummy
scoreboard objectives add go.shake dummy

# Constantes
scoreboard players set #2 go.tmp 2
scoreboard players set #3 go.tmp 3
scoreboard players set #4 go.tmp 4
scoreboard players set #5 go.tmp 5
scoreboard players set #6 go.tmp 6
scoreboard players set #10 go.tmp 10
scoreboard players set #12 go.tmp 12
scoreboard players set #13 go.tmp 13
scoreboard players set #20 go.tmp 20
scoreboard players set #47 go.tmp 47
scoreboard players set #60 go.tmp 60
scoreboard players set #130 go.tmp 130
scoreboard players set #150 go.tmp 150
scoreboard players set #200 go.tmp 200
scoreboard players set #3600 go.tmp 3600

# Botón de reaparecer (trigger: lo puede usar cualquier jugador sin OP)
scoreboard objectives add go.respawn trigger

# Sin pantalla de muerte: la cinemática la sustituye
gamerule immediate_respawn true

tellraw @a [{text:"[Game Over] ",color:"dark_red",bold:true},{text:"Datapack cargado.",color:"gray",bold:false}]
