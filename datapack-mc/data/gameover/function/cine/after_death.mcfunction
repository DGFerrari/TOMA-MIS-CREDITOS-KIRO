# Fin de la fase 0 (muerte + GAME OVER) -> fase 1 (círculo). En la victoria: Staff Roll (fase 9).
scoreboard players set @s go.respawn 0
scoreboard players enable @s go.respawn
scoreboard players set @s go.car 0
scoreboard players set @s go.cw 10
scoreboard players add @s go.achn 0
scoreboard players set @s go.pt 0
scoreboard players set @s go.ph 1
execute if score @s go.kind matches 10 run scoreboard players set @s go.ph 9
