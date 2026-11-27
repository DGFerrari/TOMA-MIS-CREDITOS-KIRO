# Macro: $(d) distancia, $(h) altura. Siempre mira al cuerpo.
$execute at @e[tag=go.pivot,tag=go.mine,limit=1] run tp @e[tag=go.cam,tag=go.mine,limit=1] ^ ^$(h) ^-$(d) facing ~ ~0.4 ~
