# Resumen guardado al morir (death/collect): causa, tiempo vivo, logros, muertes
function gameover:death/load

title @s times 15 70 15
function gameover:timer/summary with storage gameover:tmp sum

playsound minecraft:block.respawn_anchor.deplete master @s ~ ~ ~ 1 0.5
playsound minecraft:block.bell.resonate master @s ~ ~ ~ 0.6 0.5
