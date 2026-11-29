# Macro: título para todos los que no están en cinemática, con el icono del logro
title @a[tag=!go.in_cine] times 5 60 15
$title @a[tag=!go.in_cine] subtitle ["",{text:"👤 ",color:"gray"},{text:"$(who)",color:"aqua",bold:true},{text:"   ⏱ ",color:"gray"},{text:"$(time)",color:"green"}]
$title @a[tag=!go.in_cine] title ["",{object:"atlas",atlas:"$(atlas)",sprite:"$(sprite)"},{text:" "},{translate:"$(key)",color:"gold"}]
execute if score #snd go.tmp matches 1 as @a[tag=!go.in_cine] at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.5 1.3
