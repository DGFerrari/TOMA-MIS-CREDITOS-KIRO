# Macro: $(s) segundos. Deforma la pantalla (efecto de náusea, sin partículas).
# Nota: Speed no sirve aquí; Minecraft solo cambia el FOV cuando la cámara es el propio jugador,
# y durante la cinemática la cámara es otra entidad (spectate).
$effect give @a[tag=go.aud] minecraft:nausea $(s) 0 true
