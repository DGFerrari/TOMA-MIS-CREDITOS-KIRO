function gameover:mem/snap
execute store result storage gameover:tmp hid.id int 1 run scoreboard players get @s go.id
function gameover:mem/hist_store with storage gameover:tmp hid
