scoreboard players operation @s go.bh = #t go.tmp
scoreboard players set #yaw go.tmp 172
scoreboard players operation #m go.tmp = #t go.tmp
scoreboard players operation #m go.tmp %= #4 go.tmp
execute if score #m go.tmp matches 2.. run scoreboard players set #yaw go.tmp 188
function gameover:cine/place_body
