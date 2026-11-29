# Primera vez con jugadores conectados: registrar en silencio los logros que ya se tenían
scoreboard players set #silent go.tmp 1
function gameover:ach/detect
scoreboard players set #silent go.tmp 0
scoreboard players set #loginit go.tmp 1
