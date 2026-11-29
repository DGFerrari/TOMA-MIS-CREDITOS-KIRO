# Macro: $(lx) $(ly) $(lz) punto suavizado, $(d) distancia, $(h) altura, $(lh) altura del punto mirado.
$execute positioned $(lx) $(ly) $(lz) rotated as @e[tag=go.pivot,tag=go.mine,limit=1] run tp @e[tag=go.cam,tag=go.mine,limit=1] ^ ^$(h) ^-$(d) facing ~ ~$(lh) ~
