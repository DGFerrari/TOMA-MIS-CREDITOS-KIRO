# Congelado: tirita cada vez más despacio, se queda rígido y se rompe como el hielo
execute if score #t go.tmp matches 1 run playsound minecraft:block.powder_snow.step master @a[tag=go.aud] ~ ~ ~ 1 0.6

# Tiritar (yaw 176/184 alternando cada 2 ticks) hasta el tick 58
scoreboard players operation #m go.tmp = #t go.tmp
scoreboard players operation #m go.tmp %= #4 go.tmp
execute if score #t go.tmp matches ..58 if score #m go.tmp matches 0 as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ 176 ~
execute if score #t go.tmp matches ..58 if score #m go.tmp matches 2 as @e[tag=go.body,tag=go.mine,limit=1] at @s run tp @s ~ ~ ~ 184 ~

scoreboard players operation #m3 go.tmp = #t go.tmp
scoreboard players operation #m3 go.tmp %= #3 go.tmp
execute if score #t go.tmp matches ..71 if score #m3 go.tmp matches 0 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:snowflake ~ ~1 ~ 0.35 0.6 0.35 0.02 5 force @a[tag=go.aud]
execute if score #t go.tmp matches ..71 if score #m3 go.tmp matches 1 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:item_snowball ~ ~1.2 ~ 0.3 0.5 0.3 0.05 2 force @a[tag=go.aud]
execute if score #t go.tmp matches 8 run function gameover:cine/kind/freeze_hurt
execute if score #t go.tmp matches 26 run function gameover:cine/kind/freeze_hurt
execute if score #t go.tmp matches 30 run function gameover:cine/events/kneel
execute if score #t go.tmp matches 44 run function gameover:cine/kind/freeze_hurt
execute if score #t go.tmp matches 60 run playsound minecraft:block.glass.place master @a[tag=go.aud] ~ ~ ~ 1 0.5
execute if score #t go.tmp matches 60 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:block{block_state:"minecraft:ice"} ~ ~1 ~ 0.3 0.6 0.3 0 20 force @a[tag=go.aud]
# Se hace añicos
execute if score #t go.tmp matches 72 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:block{block_state:"minecraft:ice"} ~ ~1 ~ 0.4 0.7 0.4 0 80 force @a[tag=go.aud]
execute if score #t go.tmp matches 72 at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:snowflake ~ ~1 ~ 0.4 0.6 0.4 0.15 30 force @a[tag=go.aud]
execute if score #t go.tmp matches 72 run playsound minecraft:block.glass.break master @a[tag=go.aud] ~ ~ ~ 1 0.6
execute if score #t go.tmp matches 72 run function gameover:cine/events/collapse

execute if score #t go.tmp matches 93..159 if score #m20 go.tmp matches 0 at @e[tag=go.pivot,tag=go.mine,limit=1] run particle minecraft:snowflake ~ ~0.4 ~ 0.4 0.1 0.4 0.01 4 force @a[tag=go.aud]