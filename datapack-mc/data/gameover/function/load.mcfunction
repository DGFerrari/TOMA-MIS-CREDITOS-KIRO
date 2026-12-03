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
# Registro de logros: go.got = #a<i> ya conseguido; carrusel: go.cx/go.tx posición del icono, go.cw espera
scoreboard objectives add go.got dummy
scoreboard objectives add go.cx dummy
scoreboard objectives add go.tx dummy
scoreboard objectives add go.cw dummy
scoreboard players add #logn go.tmp 0
scoreboard players add #run go.tmp 0
execute unless data storage gameover:log list run data modify storage gameover:log list set value []
# Constantes del menú final: color de cada apartado y barras de progreso
data modify storage gameover:const color set value {story:"green",nether:"red",end:"light_purple",adventure:"gold",husbandry:"aqua"}
data modify storage gameover:const bar set value ["","█","██","███","████","█████","██████","███████","████████","█████████","██████████"]
data modify storage gameover:const bar20 set value ["","█","██","███","████","█████","██████","███████","████████","█████████","██████████","███████████","████████████","█████████████","██████████████","███████████████","████████████████","█████████████████","██████████████████","███████████████████","████████████████████"]
# Registro de logros con formato antiguo: se vuelve a registrar (en silencio, hora "antes")
execute unless data storage gameover:log {v:4} run function gameover:ach/migrate
# Recuerdos: go.mem = nº del logro pulsado en el menú (trigger, sin OP)
scoreboard objectives add go.mem trigger
# Recuerdos animados: go.mf tick de la reproducción, go.ai nº de actor
scoreboard objectives add go.mf dummy
scoreboard objectives add go.ai dummy
# Staff Roll: go.rn nº de planos, go.rl ticks por plano (#3740 = canción menos el plano final)
scoreboard objectives add go.rn dummy
scoreboard objectives add go.rl dummy
# go.skip = botón [SALTAR STAFF ROLL] del chat (trigger, sin OP)
scoreboard objectives add go.skip trigger
scoreboard players set #3740 go.tmp 3740
scoreboard players set #50 go.tmp 50
# Recuerdos: go.dmg = daño hecho (estadística), go.atk = cuándo pegó por última vez (#now)
scoreboard objectives add go.dmg minecraft.custom:minecraft.damage_dealt
scoreboard objectives add go.atk dummy
# Cámara suavizada: punto mirado (go.lx/ly/lz), altura mirada (go.clh), velocidad de giro (go.cys)
scoreboard objectives add go.lx dummy
scoreboard objectives add go.ly dummy
scoreboard objectives add go.lz dummy
scoreboard objectives add go.clh dummy
scoreboard objectives add go.cys dummy
# Fases de la cinemática: go.ph fase, go.pt ticks en la fase; cámara suave: go.cd distancia, go.ch altura, go.cpi inclinación
scoreboard objectives add go.ph dummy
scoreboard objectives add go.pt dummy
scoreboard objectives add go.cd dummy
scoreboard objectives add go.ch dummy
scoreboard objectives add go.cpi dummy
# Nº total de logros del juego (26.3) para la victoria
scoreboard players set #total go.tmp 126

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
scoreboard players set #40 go.tmp 40
scoreboard players set #8 go.tmp 8
scoreboard players set #140 go.tmp 140
scoreboard players set #1000 go.tmp 1000
scoreboard players set #100 go.tmp 100
scoreboard players set #200 go.tmp 200
scoreboard players set #3600 go.tmp 3600

# Botón de reaparecer (trigger: lo puede usar cualquier jugador sin OP)
scoreboard objectives add go.respawn trigger

# Sin pantalla de muerte: la cinemática la sustituye
gamerule immediate_respawn true

tellraw @a [{text:"[Game Over] ",color:"dark_red",bold:true},{text:"Datapack cargado.",color:"gray",bold:false}]
