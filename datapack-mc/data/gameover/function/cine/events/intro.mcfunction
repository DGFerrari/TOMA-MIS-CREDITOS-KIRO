# Victoria: sin oscuridad ni quejidos
execute if score @s go.kind matches 10 run return run playsound minecraft:block.beacon.power_select master @s ~ ~ ~ 1 1.2

effect give @s minecraft:darkness 8 0 true
playsound minecraft:entity.player.hurt master @s ~ ~ ~ 1 0.6
playsound minecraft:ambient.cave master @s ~ ~ ~ 1 0.8
