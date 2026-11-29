# La flecha se coloca arriba a la derecha del círculo (visto desde la cámara) y rebota
scoreboard players operation #b go.tmp = #t go.tmp
scoreboard players operation #b go.tmp %= #20 go.tmp
execute if score #b go.tmp matches 0..4 at @e[tag=go.pivot,tag=go.mine,limit=1] positioned ~ ~0.3 ~ facing entity @e[tag=go.cam,tag=go.mine,limit=1] feet run tp @e[tag=go.arrow,tag=go.mine,limit=1] ^2.4 ^2.4 ^
execute if score #b go.tmp matches 5..9 at @e[tag=go.pivot,tag=go.mine,limit=1] positioned ~ ~0.3 ~ facing entity @e[tag=go.cam,tag=go.mine,limit=1] feet run tp @e[tag=go.arrow,tag=go.mine,limit=1] ^2.2 ^2.2 ^
execute if score #b go.tmp matches 10..14 at @e[tag=go.pivot,tag=go.mine,limit=1] positioned ~ ~0.3 ~ facing entity @e[tag=go.cam,tag=go.mine,limit=1] feet run tp @e[tag=go.arrow,tag=go.mine,limit=1] ^2.0 ^2.0 ^
execute if score #b go.tmp matches 15..19 at @e[tag=go.pivot,tag=go.mine,limit=1] positioned ~ ~0.3 ~ facing entity @e[tag=go.cam,tag=go.mine,limit=1] feet run tp @e[tag=go.arrow,tag=go.mine,limit=1] ^2.2 ^2.2 ^
