# Macro: $(d) distancia, $(h) altura, $(lh) altura del punto al que mira.
$execute at @e[tag=go.pivot,tag=go.mine,limit=1] run tp @e[tag=go.cam,tag=go.mine,limit=1] ^ ^$(h) ^-$(d) facing ~ ~$(lh) ~
