# ¡PLAF! Contra el suelo, de cara
scoreboard players set @s go.bh 0
scoreboard players set #yaw go.tmp 180
function gameover:cine/place_body
data modify entity @e[tag=go.body,tag=go.mine,limit=1] pose set value "swimming"
execute as @e[tag=go.body,tag=go.mine,limit=1] at @s run damage @s 3 minecraft:generic
scoreboard players set @s go.shake 10

execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:explosion ~ ~0.3 ~ 0.3 0 0.3 0 2 force @a[tag=go.aud]
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:dust_plume ~ ~0.1 ~ 0.8 0 0.8 0.05 40 force @a[tag=go.aud]
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:poof ~ ~0.2 ~ 0.6 0.1 0.6 0.08 25 force @a[tag=go.aud]
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:crit ~ ~0.3 ~ 0.4 0.2 0.4 0.4 20 force @a[tag=go.aud]
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:damage_indicator ~ ~0.4 ~ 0.3 0.1 0.3 0.1 6 force @a[tag=go.aud]
playsound minecraft:item.mace.smash_ground_heavy master @a[tag=go.aud] ~ ~ ~ 1 0.7
playsound minecraft:entity.player.big_fall master @a[tag=go.aud] ~ ~ ~ 1 0.6
playsound minecraft:entity.zombie.break_wooden_door master @a[tag=go.aud] ~ ~ ~ 0.4 1.6
