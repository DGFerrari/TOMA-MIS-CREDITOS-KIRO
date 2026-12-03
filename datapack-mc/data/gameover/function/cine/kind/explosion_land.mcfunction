scoreboard players set @s go.bh 0
scoreboard players set #yaw go.tmp 200
function gameover:cine/place_body
data modify entity @e[tag=go.body,tag=go.mine,limit=1] pose set value "sleeping"
execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run damage @s 2 minecraft:generic
scoreboard players set @s go.shake 6
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:dust_plume ~ ~0.1 ~ 0.7 0 0.7 0.05 30 force @a[tag=go.aud]
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:poof ~ ~0.2 ~ 0.5 0.1 0.5 0.05 15 force @a[tag=go.aud]
playsound minecraft:entity.player.big_fall master @a[tag=go.aud] ~ ~ ~ 1 0.6
playsound minecraft:item.mace.smash_ground master @a[tag=go.aud] ~ ~ ~ 0.7 0.7
