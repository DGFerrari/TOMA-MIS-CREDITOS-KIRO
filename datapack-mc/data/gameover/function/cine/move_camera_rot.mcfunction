# Macro: $(lx) $(ly) $(lz) punto suavizado, $(d) $(h) posición, $(y) $(p) rotación fija
$execute positioned $(lx) $(ly) $(lz) rotated as @e[tag=go.pivot,tag=go.mine,limit=1] run tp @e[tag=go.cam,tag=go.mine,limit=1] ^ ^$(h) ^-$(d) $(y) $(p)
