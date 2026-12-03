# Parábola: u = t - 20 (0..20), altura = 1.3u - 0.065u^2 bloques (máx. 6.5)
scoreboard players operation #u go.tmp = #t go.tmp
scoreboard players remove #u go.tmp 20
scoreboard players operation #a go.tmp = #u go.tmp
scoreboard players operation #a go.tmp *= #130 go.tmp
scoreboard players operation #b go.tmp = #u go.tmp
scoreboard players operation #b go.tmp *= #u go.tmp
scoreboard players operation #b go.tmp *= #13 go.tmp
scoreboard players operation #b go.tmp /= #2 go.tmp
scoreboard players operation @s go.bh = #a go.tmp
scoreboard players operation @s go.bh -= #b go.tmp
execute if score @s go.bh matches ..0 run scoreboard players set @s go.bh 0

# Gira 36º por tick
scoreboard players operation #yaw go.tmp = #u go.tmp
scoreboard players operation #yaw go.tmp *= #6 go.tmp
scoreboard players operation #yaw go.tmp *= #6 go.tmp
scoreboard players add #yaw go.tmp 180
function gameover:cine/place_body

execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:smoke ~ ~0.4 ~ 0.2 0.2 0.2 0.01 4 force @a[tag=go.aud]
execute at @e[tag=go.body,tag=go.mine,limit=1] run particle minecraft:flame ~ ~0.4 ~ 0.2 0.2 0.2 0.01 2 force @a[tag=go.aud]