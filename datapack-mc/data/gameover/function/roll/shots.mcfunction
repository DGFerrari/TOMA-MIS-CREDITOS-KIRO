# Qué plano toca (#ri) y en qué tick del plano estamos (#rt)
scoreboard players operation #ri go.tmp = @s go.pt
scoreboard players remove #ri go.tmp 2
scoreboard players operation #rt go.tmp = #ri go.tmp
scoreboard players operation #ri go.tmp /= @s go.rl
scoreboard players operation #rt go.tmp %= @s go.rl
execute if score #rt go.tmp matches 0 run function gameover:roll/shot_begin
function gameover:roll/shot_tick
