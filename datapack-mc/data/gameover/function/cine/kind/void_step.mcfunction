# altura = -0.025 * t^2 bloques (unos 48 bloques en el tick 44)
scoreboard players operation #f go.tmp = #t go.tmp
scoreboard players operation #f go.tmp *= #f go.tmp
scoreboard players operation #f go.tmp *= #5 go.tmp
scoreboard players operation #f go.tmp /= #2 go.tmp
scoreboard players set @s go.bh 0
scoreboard players operation @s go.bh -= #f go.tmp

# Da vueltas mientras cae
scoreboard players operation #yaw go.tmp = #t go.tmp
scoreboard players operation #yaw go.tmp *= #12 go.tmp
scoreboard players add #yaw go.tmp 180
function gameover:cine/place_body

execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:portal ~ ~1 ~ 0.4 0.6 0.4 0.5 8 force @a[tag=go.aud]
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:reverse_portal ~ ~1 ~ 0.3 0.5 0.3 0.02 4 force @a[tag=go.aud]