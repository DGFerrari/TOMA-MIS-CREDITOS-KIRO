# Se dobla de dolor
data modify entity @e[tag=go.body,tag=go.mine,limit=1] pose set value "crouching"
execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ 180 25
playsound minecraft:entity.player.breath master @a[tag=go.aud] ~ ~ ~ 1 0.6
