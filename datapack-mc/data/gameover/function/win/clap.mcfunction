# El choque de manos
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:crit ~ ~1.5 ~ 0.1 0.1 0.1 0.6 40 force @s
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:totem_of_undying ~ ~1.5 ~ 0.2 0.2 0.2 0.5 60 force @s
execute at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:firework ~ ~1.5 ~ 0.1 0.1 0.1 0.25 40 force @s
scoreboard players set @s go.shake 6
playsound minecraft:entity.player.attack.crit master @s ~ ~ ~ 1 1.2
playsound minecraft:block.note_block.bell master @s ~ ~ ~ 1 1.5
playsound minecraft:entity.firework_rocket.blast master @s ~ ~ ~ 1 1
playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
