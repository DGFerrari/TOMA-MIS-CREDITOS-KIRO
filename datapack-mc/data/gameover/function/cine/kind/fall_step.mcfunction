# altura = 12 - 0.047 * t^2 bloques (llega al suelo en el tick 16)
scoreboard players operation #f go.tmp = #t go.tmp
scoreboard players operation #f go.tmp *= #f go.tmp
scoreboard players operation #f go.tmp *= #47 go.tmp
scoreboard players operation #f go.tmp /= #10 go.tmp
scoreboard players set @s go.bh 1200
scoreboard players operation @s go.bh -= #f go.tmp
execute if score @s go.bh matches ..0 run scoreboard players set @s go.bh 0
scoreboard players set #yaw go.tmp 180
function gameover:cine/place_body

execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:cloud ~ ~1.8 ~ 0.2 0.3 0.2 0.02 3 force @a[tag=go.aud]
execute if score #t go.tmp matches 1 run playsound minecraft:item.elytra.flying master @a[tag=go.aud] ~ ~ ~ 0.6 1.6
